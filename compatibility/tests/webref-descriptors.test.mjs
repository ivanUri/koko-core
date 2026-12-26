import assert from "node:assert/strict";
import test from "node:test";
import { buildWebRefDescriptor, renderZigDescriptor } from "../bindings/descriptors.mjs";

test("WebRef descriptors preserve every definition kind and member range", () => {
  const inventory = {
    source: "webref",
    context: "Window",
    contentHash: "sha256:test",
    definitions: [
      { id: "webref/enum/Mode", kind: "enum", name: "Mode", source: { file: "dom.idl", line: 2 }, values: ["a", "b"] },
      { id: "webref/interface/Thing", kind: "interface", name: "Thing", applicable: true, source: { file: "dom.idl", line: 4 }, exposure: { contexts: ["Window"] } },
      { id: "webref/dictionary/Options", kind: "dictionary", name: "Options", source: { file: "dom.idl", line: 8 } },
      { id: "webref/callback/Done", kind: "callback", name: "Done", source: { file: "dom.idl", line: 12 }, returnType: "undefined", arguments: [{ name: "value", type: "DOMString" }], extendedAttributes: [{ name: "Exposed", value: "Window" }] },
    ],
    members: [
      { id: "Thing/attribute/value", interfaceId: "webref/interface/Thing", interface: "Thing", kind: "attribute", name: "value", source: { file: "dom.idl", line: 5 }, type: "DOMString" },
      { id: "Options/member/name", interfaceId: "webref/dictionary/Options", interface: "Options", kind: "dictionary-member", name: "name", source: { file: "dom.idl", line: 9 }, type: "DOMString", required: true },
    ],
  };

  const descriptor = buildWebRefDescriptor(inventory);
  assert.equal(descriptor.counts.definitions, 4);
  assert.equal(descriptor.counts.members, 2);
  assert.equal(descriptor.counts.runtimeDefinitions, 1);
  assert.deepEqual(descriptor.counts.byKind, { callback: 1, dictionary: 1, enum: 1, interface: 1 });
  assert.deepEqual(descriptor.values.map((value) => value.value), ["a", "b"]);
  const callback = descriptor.definitions.find((definition) => definition.name === "Done");
  assert.deepEqual(callback.arguments, [{ name: "value", type: "DOMString", typeDescriptor: null, optional: false, variadic: false, default: null, extendedAttributes: [] }]);
  assert.deepEqual(callback.extendedAttributes, [{ name: "Exposed", value: "Window" }]);
  for (const definition of descriptor.definitions) {
    assert.equal(descriptor.members.slice(definition.memberStart, definition.memberStart + definition.memberCount).every((member) => member.interfaceId === definition.id), true);
  }

  const zig = renderZigDescriptor(descriptor);
  assert.match(zig, /status: METADATA/);
  assert.match(zig, /pub const definitions = \[_\]Definition\{/);
  assert.match(zig, /webref\/interface\/Thing/);
});
