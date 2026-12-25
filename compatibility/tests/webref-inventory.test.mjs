import assert from "node:assert/strict";
import test from "node:test";
import { mkdtemp, readFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { buildWebRefInventory } from "../webref/inventory.mjs";
import { generateSkeleton } from "../skeleton/generate.mjs";
import { stableJson } from "../lib/model.mjs";

const root = "compatibility/tests/fixtures/webref-curated";

test("WebRef curated inventory consumes JSON definitions and resolves the WebIDL graph", async () => {
  const inventory = await buildWebRefInventory({ root, context: "Window" });
  const byName = (name) => inventory.definitions.find((definition) => definition.name === name);

  assert.equal(inventory.schemaVersion, 6);
  assert.equal(inventory.kind, "webref-curated-inventory");
  assert.equal(inventory.events.length, 1);
  assert.deepEqual(inventory.includes.map((item) => [item.target, item.mixin]), [["Child", "Mixin"]]);
  assert.equal(byName("Child").inheritanceChain[0], "Base");
  assert.equal(byName("Child").exposure.contexts[0], "Window");
  assert.equal(inventory.members.find((member) => member.interface === "Child" && member.name === "label").includedFrom, "Mixin");
  assert.equal(inventory.members.find((member) => member.interface === "Child" && member.name === "extra").type, "long");
  assert.equal(inventory.definitions.find((definition) => definition.name === "Options").kind, "dictionary");
  assert.equal(inventory.definitions.find((definition) => definition.name === "Mode").kind, "enum");
  assert.equal(inventory.definitions.find((definition) => definition.name === "Name").kind, "typedef");
  assert.equal(inventory.definitions.find((definition) => definition.name === "Callback").kind, "callback");
  assert.equal(inventory.definitions.find((definition) => definition.name === "Tools").kind, "namespace");
  assert.equal(inventory.definitions.find((definition) => definition.name === "Listener").kind, "callback-interface");
  assert.equal(inventory.members.filter((member) => member.interface === "Child" && member.kind === "constructor").length, 2);
  assert.equal(inventory.members.find((member) => member.interface === "Child" && member.kind === "iterable").type, "DOMString");
  assert.match(inventory.definitions.find((definition) => definition.name === "Child").source.file, /^idlparsed\/fixture\.json$/);
});

test("WebRef curated inventory is deterministic", async () => {
  const first = await buildWebRefInventory({ root });
  const second = await buildWebRefInventory({ root });
  assert.equal(first.contentHash, second.contentHash);
  assert.equal(stableJson(first), stableJson(second));
});

test("skeleton generation is idempotent and records the inventory diff", async () => {
  const inventory = await buildWebRefInventory({ root });
  const output = await mkdtemp(join(tmpdir(), "koko-webref-skeleton-"));
  const first = await generateSkeleton({ expected: inventory, output });
  const second = await generateSkeleton({ expected: inventory, output });
  assert.equal(first.manifest.files.length, inventory.definitions.length);
  assert.equal(second.manifest.diff.addedDefinitions, 0);
  assert.equal(second.manifest.diff.removedDefinitions, 0);
  const manifest = JSON.parse(await readFile(join(output, "manifest.json"), "utf8"));
  assert.equal(manifest.generatedBy, "koko-webref-skeleton-v1");
});
