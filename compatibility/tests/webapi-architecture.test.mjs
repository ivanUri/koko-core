import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import { access } from "node:fs/promises";
import test from "node:test";

const architecture = JSON.parse(await readFile("compatibility/inventory/webapi-architecture.json", "utf8"));
const handwritten = await readFile("src/core/webapi/catalog.zig", "utf8");
const css = await readFile("src/core/webapi/modules/css/CSS.zig", "utf8");
const registry = await readFile("src/core/bindings/ApiRegistry.zig", "utf8");

test("Web API ownership has one catalog and no placeholder projection", async () => {
  assert.equal(architecture.schemaVersion, 1);
  assert.deepEqual(architecture.layers.map((layer) => layer.id), ["runtime", "registration"]);
  for (const layer of architecture.layers) await access(layer.catalog);

  assert.doesNotMatch(handwritten, /\/generated\//);
  assert.match(css, /pub const name = "Css"/);
  assert.match(registry, /const Catalog = @import\("\.\.\/webapi\/catalog\.zig"\)/);
  assert.match(registry, /PageJsApis = flattenTypes\(Catalog\.PageTypes\)/);
  assert.doesNotMatch(registry, /webapi\/generated|modules\/webref/);
  await assert.rejects(access("src/core/webapi/generated"));
});

test("handwritten catalogs do not duplicate a module import within a context", () => {
  for (const section of handwritten.split(/pub const (?:PageTypes|WorkerTypes|SharedWorkerTypes) =/).slice(1)) {
    const imports = [...section.matchAll(/@import\("([^"]+)"\)(?:\.([A-Za-z0-9_]+))?/g)]
      .map((match) => `${match[1]}#${match[2] ?? "module"}`);
    assert.equal(new Set(imports).size, imports.length);
  }
});
