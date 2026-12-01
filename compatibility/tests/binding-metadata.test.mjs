import assert from "node:assert/strict";
import test from "node:test";
import {parseWebIDL} from "../webidl/parser.mjs";
import {generateBindingMetadata,renderZigMetadata} from "../webidl/binding-metadata.mjs";

test("WebIDL argument metadata preserves variadic, range annotation and unions", () => {
  const members = parseWebIDL("interface Example { [Throws] (DOMString or long) read([EnforceRange] long x, optional record<DOMString, long> options = {}); undefined add(DOMString... values); };")[0].members;
  assert.equal(members[0].name, "read");
  assert.equal(members[0].arguments[0].extendedAttributes[0].name, "EnforceRange");
  assert.equal(members[0].arguments[1].optional, true);
  assert.equal(members[1].arguments[0].variadic, true);
  assert.equal(members[1].arguments[0].type, "DOMString");
});

test("binding metadata groups overloads and emits stable Zig length descriptors", () => {
  const members = parseWebIDL("interface Example { undefined read(long x); undefined read(long x, optional DOMString label); undefined add(DOMString... values); };")[0].members.map(m=>({...m,interface:"Example"}));
  const inventory = {kind:"webidl-inventory",source:"fixture",members};
  const out = generateBindingMetadata(inventory);
  const read = out.bindings.find(b=>b.name==="read");
  assert.equal(read.length,1);
  assert.equal(read.signatures.length,2);
  assert.equal(read.requiresManualReview,true);
  assert.equal(out.bindings.find(b=>b.name==="add").length,0);
  assert.match(renderZigMetadata(out), /\.length = 1/);
  assert.deepEqual(out,generateBindingMetadata({...inventory,members:[...members].reverse()}));
});
