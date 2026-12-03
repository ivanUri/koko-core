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
