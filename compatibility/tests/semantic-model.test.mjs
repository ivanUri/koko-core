import assert from "node:assert/strict";
import test from "node:test";
import {parseWebIDL,parseIncludes} from "../webidl/parser.mjs";
import {resolveDefinitions} from "../webidl/resolver.mjs";
import {describeType} from "../webidl/type-system.mjs";
import {exposedIn} from "../webidl/exposure.mjs";

function model(input,context="Window") {
  return resolveDefinitions({definitions:parseWebIDL(input),includes:parseIncludes(input),source:"fixture",context});
}
test("merge partial declarations and all mixin fragments, preserve exposure and inheritance",()=>{
  const m=model(`[Exposed=(Window,Worker)] interface Parent {};
  [Exposed=Window] interface Child : Parent { undefined f(long x); };
  partial interface Child { undefined f(DOMString x); };
  interface mixin M { attribute long a; };
  partial interface mixin M { attribute DOMString b; };
  Child includes M;
  [Exposed=DedicatedWorker,SecureContext] interface Other {};
  typedef sequence<DOMString> Names;`);
  const child=m.definitions.find(d=>d.name==="Child");
  assert.deepEqual(child.inheritanceChain,["Parent"]);
  assert.equal(child.members.length,4);
  assert.equal(child.members.filter(x=>x.includedFrom==="M").length,2);
  assert.equal(m.definitions.filter(d=>d.name==="Child").length,1);
  assert.equal(m.definitions.find(d=>d.name==="Other").applicable,false);
  assert.equal(m.definitions.find(d=>d.name==="Other").exposure.secureContext,true);
  assert.equal(exposedIn(m.definitions.find(d=>d.name==="Parent").exposure,"SharedWorker"),true);
  assert.equal(m.diagnostics.length,0);
});
test("stable signature ids survive reordering and additions",()=>{
  const one=model("interface A { undefined f(long x); attribute long a; };");
  const two=model("interface A { attribute long b; attribute long a; undefined f(long renamed); };");
  for(const member of one.members) assert.equal(two.members.find(m=>m.name===member.name).id,member.id);
});
test("type descriptors expose nested union, generic and typedef cycles",()=>{
  const types=new Map([["Names",{kind:"typedef",type:"sequence<DOMString>"}],["Loop",{kind:"typedef",type:"Loop"}]]);
  const desc=describeType("(Names or long)?",types);
  assert.equal(desc.nullable,true);
  assert.equal(desc.members[0].target.arguments[0].name,"DOMString");
  assert.equal(describeType("Loop",types).target.kind,"unresolved");
});
test("parser preserves quoted URL enum values and multiword constants",()=>{
  const defs=parseWebIDL('enum URLValue { "https://example.test/" }; interface A { const unsigned long X = 1; };');
  assert.deepEqual(defs[0].values,["https://example.test/"]);
  assert.equal(defs[1].members[0].type,"unsigned long");
});
