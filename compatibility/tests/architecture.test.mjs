import test from "node:test";
import assert from "node:assert/strict";
import { inspectImports, newViolations } from "../../scripts/architecture.mjs";

test("ignores comments and embedded JavaScript imports", () => {
  const source = [
    '// @import("koko")',
    "const s = " + JSON.stringify('@import("koko")') + ";",
    '    \\\\ @import("koko")',
    'const f = @import("../browser/Frame.zig");',
    'const p = @import("../../protocols/cdp/CDP.zig");',
  ].join("\n");
  const edges = inspectImports("src/core/webapi/Foo.zig", source);
  assert.deepEqual(edges.map(e => e.target).sort(), ["src/core/browser/Frame.zig", "src/protocols/cdp/CDP.zig"]);
  assert.equal(edges.find(e => e.target.endsWith("CDP.zig")).rule, "no-engine-to-protocol");
});

test("existing debt is reported, new forbidden imports fail", () => {
  const old = inspectImports("src/core/webapi/Foo.zig", 'const x = @import("koko");');
  const current = inspectImports("src/core/webapi/Foo.zig", 'const x = @import("koko"); const y = @import("../../adapters/cli/main.zig");');
  assert.equal(newViolations(current, old).length, 1);
  assert.equal(newViolations(old, old).length, 0);
  assert.equal(inspectImports("src/engine/root.zig", 'const x = @import("../runtime/App.zig");')[0].rule, "no-engine-to-runtime");
});

test("new platform and module boundaries prevent reverse dependencies", () => {
  const platform = inspectImports("src/core/platform/RealmState.zig", 'const frame = @import("../browser/Frame.zig"); const profile = @import("../profile/types.zig");');
  assert.equal(platform.find(e => e.target.endsWith("Frame.zig")).rule, "platform-is-leaf");
  assert.equal(platform.find(e => e.target.endsWith("types.zig")).rule, null);
  const module = inspectImports("src/core/modules/net/DataUrl.zig", 'const registry = @import("../../bindings/ApiRegistry.zig"); const url = @import("../../browser/URL.zig");');
  assert.equal(module.find(e => e.target.endsWith("ApiRegistry.zig")).rule, "no-module-to-registry");
  assert.equal(module.find(e => e.target.endsWith("URL.zig")).rule, null);
});

test("API ownership classification is exhaustive and rejects ambiguous matches", async () => {
  const { classifyRegistrationSources } = await import("../inventory/engine-layers.mjs");
  const policy = { schemaVersion: 1, groups: [
    { layer: "core", family: "dom", selectors: ["src/core/dom/"] },
    { layer: "modules", family: "network", selectors: ["src/core/webapi/net/"] },
  ] };
  const files = ["src/core/dom/Node.zig", "src/core/webapi/net/Headers.zig", "src/core/webapi/new.zig"];
  const result = classifyRegistrationSources(files, policy);
  assert.equal(result.entries.length, 3);
  assert.equal(result.unresolved[0].status, "unclassified");
  policy.groups[1].selectors.push("src/core/dom/Node.zig");
  assert.equal(classifyRegistrationSources(files, policy).unresolved[0].status, "ambiguous");
});
