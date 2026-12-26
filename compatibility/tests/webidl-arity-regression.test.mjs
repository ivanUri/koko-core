import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import { scanZigSource } from "../inventory/koko-api-inventory.mjs";

// WebIDL required argument count is independent of Zig nullability.
// This guards explicit source metadata; live descriptor and behavior checks
// remain the responsibility of coverage:runtime.
const cases = [
  [
    "src/core/webapi/modules/dom/Node.zig",
    "Node",
    {
      "isSameNode": 1,
      "contains": 1,
      "insertBefore": 2,
      "lookupNamespaceURI": 1,
      "lookupPrefix": 1,
      "isDefaultNamespace": 1
    }
  ],
  [
    "src/core/webapi/modules/dom/Document.zig",
    "Document",
    {
      "createElementNS": 2,
      "getElementById": 1,
      "getElementsByTagNameNS": 2
    }
  ],
  [
    "src/core/webapi/modules/dom/Element.zig",
    "Element",
    {
      "getAttributeNS": 2,
      "getElementsByTagNameNS": 2,
      "setAttributeNS": 3
    }
  ],
  [
    "src/core/webapi/modules/storage/storage.zig",
    "Storage",
    {
      "getItem": 1,
      "setItem": 2,
      "removeItem": 1
    }
  ],
  [
    "src/core/webapi/modules/dom/MutationObserver.zig",
    "MutationObserver",
    {
      "observe": 1
    }
  ],
  [
    "src/core/webapi/modules/selection-api/Selection.zig",
    "Selection",
    {
      "collapse": 1,
      "containsNode": 1,
      "setPosition": 1
    }
  ],
  [
    "src/core/webapi/modules/navigation/History.zig",
    "History",
    {
      "pushState": 2,
      "replaceState": 2
    }
  ],
  [
    "src/core/webapi/modules/streams/WritableStreamDefaultWriter.zig",
    "WritableStreamDefaultWriter",
    {
      "write": 0
    }
  ]
];

for (const [path, owner, members] of cases) {
  test("explicit WebIDL arity: " + owner, async () => {
    const source = await readFile(new URL("../../" + path, import.meta.url), "utf8");
    const inventory = scanZigSource(source, path);
    const api = inventory.interfaces.find(item => item.name === owner);
    assert.ok(api, owner + " binding must exist");
    for (const [name, length] of Object.entries(members)) {
      const member = api.members.find(item => item.name === name && item.kind === "operation");
      assert.ok(member, owner + "." + name + " binding must exist");
      assert.deepEqual(member.binding.arity, { value: length, source: "binding-option" }, owner + "." + name);
    }
  });
}
