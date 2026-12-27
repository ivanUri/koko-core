import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import { access } from "node:fs/promises";
import test from "node:test";

const architecture = JSON.parse(await readFile("compatibility/inventory/webapi-architecture.json", "utf8"));
const handwritten = await readFile("src/core/webapi/catalog.zig", "utf8");
const generated = await readFile("src/core/webapi/generated/page.zig", "utf8");
const css = await readFile("src/core/webapi/modules/css/CSS.zig", "utf8");
const registry = await readFile("src/core/bindings/ApiRegistry.zig", "utf8");

test("Web API ownership has one handwritten catalog and one generated projection", async () => {
  assert.equal(architecture.schemaVersion, 1);
  assert.deepEqual(architecture.layers.map((layer) => layer.id), [
    "handwritten-runtime",
    "generated-runtime",
    "generated-metadata",
    "structural-types",
    "registration",
  ]);
  assert.equal(new Set(architecture.layers.map((layer) => layer.catalog)).size, architecture.layers.length);

  for (const layer of architecture.layers) await access(layer.catalog);
  await access(architecture.layers.find((layer) => layer.id === "generated-metadata").manifest);
  await access(architecture.layers.find((layer) => layer.id === "generated-metadata").structuralReport);

  assert.doesNotMatch(handwritten, /generated_stubs/);
  assert.doesNotMatch(handwritten, /status: STUB/);
  assert.match(generated, /status: STUB/);
  assert.match(css, /pub const name = "Css"/);
  assert.doesNotMatch(generated, /modules\/cssom-1\/generated\/CSS\.zig/);
  assert.match(registry, /const Handwritten = @import\("\.\.\/webapi\/catalog\.zig"\)/);
  assert.match(registry, /const GeneratedPage = @import\("\.\.\/webapi\/generated\/page\.zig"\)/);
  assert.match(registry, /PageJsApis = flattenTypes\(Handwritten\.PageTypes\) \+\+/);
  assert.doesNotMatch(registry, /modules\/webref/);
  for (const aggregate of architecture.layers.find((layer) => layer.id === "generated-runtime").aggregates) {
    await access(aggregate);
  }
  await access(architecture.layers.find((layer) => layer.id === "structural-types").graph);
});

test("handwritten catalogs do not duplicate a module import within a context", () => {
  for (const section of handwritten.split(/pub const (?:PageTypes|WorkerTypes|SharedWorkerTypes) =/).slice(1)) {
    const imports = [...section.matchAll(/@import\("([^"]+)"\)(?:\.([A-Za-z0-9_]+))?/g)]
      .map((match) => `${match[1]}#${match[2] ?? "module"}`);
    assert.equal(new Set(imports).size, imports.length);
  }
});
