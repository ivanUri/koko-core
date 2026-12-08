import test from "node:test";
import assert from "node:assert/strict";
import {compareInventories} from "../webidl/audit-model.mjs";
import {generateBindingMetadata} from "../webidl/binding-metadata.mjs";

function inventory(member={}) {
  return {schemaVersion:5,kind:"webidl-inventory",contentHash:"sha256:test",source:"fixture",context:"Window",
    definitions:[{id:"fixture/interface/X",kind:"interface",name:"X",inherited:null}],includes:[],diagnostics:[],
    members:[{id:"X/operation/f",kind:"operation",name:"f",interface:"X",arguments:[{name:"x",type:"octet",optional:false,variadic:false,default:null,extendedAttributes:[]}],...member}]};
}
test("audit distinguishes missing, added, changed and refuses incomparable inputs",()=>{
  const old=inventory(),next=inventory({name:"g"});
  assert.equal(compareInventories(old,old).equal,true);
  assert.equal(compareInventories(old,next).members.changed.length,1);
  assert.equal(compareInventories(old,{...next,members:[]}).members.missing.length,1);
  assert.throws(()=>compareInventories(old,{...old,contentHash:"different"}),/Incomparable/);
  assert.throws(()=>compareInventories(old,{...old,members:[...old.members,...old.members]}),/Duplicate/);
});
test("audit treats nested conversion annotations as semantic differences",()=>{
  const old=inventory(),arg=old.members[0].arguments[0];
  const empty=inventory({arguments:[{...arg,typeAnnotations:{extendedAttributes:[]}}]});
  assert.equal(compareInventories(old,empty).equal,true);
  const annotated=inventory({arguments:[{...arg,typeAnnotations:{extendedAttributes:[],children:[{extendedAttributes:[{name:"Clamp"}]}]}}]});
  assert.equal(compareInventories(old,annotated).members.changed.length,1);
  const binding=generateBindingMetadata(annotated).bindings[0];
  assert.equal(binding.requiresManualReview,true);
  assert.deepEqual(binding.signatures[0].arguments[0].typeAnnotations.children[0].extendedAttributes,[{name:"Clamp"}]);
});
test("audit reports definition and mixin changes rather than a boolean alone",()=>{
  const old=inventory();
  const next={...old,definitions:[{...old.definitions[0],inherited:"Parent"}],includes:[{target:"X",mixin:"M",source:{file:"test.idl",line:1}}]};
  const diff=compareInventories(old,next);
  assert.equal(diff.definitions.changed.length,1);
  assert.equal(diff.includesChanged,true);
  assert.equal(diff.equal,false);
});
