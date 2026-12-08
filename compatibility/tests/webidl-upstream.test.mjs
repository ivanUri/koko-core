import test from "node:test";
import assert from "node:assert/strict";
import {parseUpstream,parseUpstreamFile,validateUpstream} from "../webidl/upstream-parser.mjs";
import {buildWebIDLInventory} from "../webidl/inventory.mjs";

test("upstream parser maps exposure, inheritance, overloads, mixins, and defaults",()=>{
  const {definitions,includes}=parseUpstream(
    "[Exposed=(Window,Worker)] interface Base {}; "+
    "[Exposed=Window] interface Child : Base { constructor(optional DOMString x = \"\"); getter DOMString (DOMString key); undefined f((DOMString or long)? x); undefined f(long x); }; "+
    "partial interface Child { readonly attribute boolean active; }; "+
    "interface mixin M { attribute DOMString label; }; Child includes M; "+
    "dictionary Init { required DOMString name; sequence<long> items = []; };");
  const child=definitions.find(d=>d.name==="Child");
  assert.deepEqual(child.extendedAttributes,[{name:"Exposed",value:"Window"}]);
  assert.equal(child.inherited,"Base");
  assert.equal(child.members[0].arguments[0].default,'""');
  assert.equal(child.members[1].kind,"special-operation");
  assert.equal(child.members[2].arguments[0].type,"(DOMString or long)?");
  assert.equal(includes[0].mixin,"M");
  assert.equal(definitions.find(d=>d.name==="Init").members[1].default,"[]");
});
test("upstream parser preserves type annotations and modern async iterable syntax",()=>{
  const {definitions}=parseUpstream("interface X { undefined f(sequence<[Clamp] octet> x); async_iterable<any>(optional boolean preventCancel = false); };");
  const [f,iter]=definitions[0].members;
  assert.equal(f.arguments[0].type,"sequence<octet>");
  assert.equal(f.arguments[0].typeAnnotations.children[0].extendedAttributes[0].name,"Clamp");
  assert.equal(iter.kind,"async-iterable");
  assert.equal(iter.arguments[0].default,"false");
});
test("upstream syntax failures are not silently accepted",()=>{
  assert.throws(()=>parseUpstream("interface Broken { attribute ; };"));
  const {ast}=parseUpstream("[Exposed=Window] interface Valid {};");
  assert.ok(Array.isArray(validateUpstream(ast)));
});
test("inventory supports explicit upstream parser injection",async()=>{
  const model=await buildWebIDLInventory({root:"compatibility/tests/fixtures/webidl-upstream",source:"fixture",context:"Window",parseFile:parseUpstreamFile});
  assert.equal(model.schemaVersion,5);
  assert.equal(model.members.find(m=>m.interface==="Example"&&m.name==="enabled").readonly,true);
  assert.equal(model.members.find(m=>m.interface==="Example"&&m.name==="label").includedFrom,"ExampleMixin");
});

test("upstream AST preserves constant literals and multiline source references",()=>{
  const {definitions}=parseUpstream("interface Example {\n  unsigned long\n    read();\n  const unsigned long X = 0x10;\n};","multi.idl");
  assert.equal(definitions[0].members[0].source.line,2);
  assert.equal(definitions[0].members[1].value,"0x10");
});
