import assert from "node:assert/strict";
import { test } from "node:test";
import { compareSignatures, renderMarkdown } from "../signatures.mjs";

const argument = (optional = false) => ({ optional, variadic: false });
const idl = (name, kind, extra = {}) => ({ interface: "Thing", name, kind, arguments: [], extendedAttributes: [], static: false, ...extra });
const koko = (name, kind, binding) => ({ name, kind, binding, signals: {}, source: { file: "Thing.zig", start: { line: 1 } } });
const accessor = (setter) => ({ factory: "bridge.accessor", static: false, getter: "get", setter });
const operation = (length) => ({ factory: "bridge.function", static: false, arity: length === null ? { value: null } : { value: length } });

function compare(declared, implemented, options) {
  return compareSignatures(
    { definitions: [{ name: "Thing", kind: "interface" }], members: declared },
    { interfaces: [{ name: "Thing", exposure: ["Window"], constructors: [], members: implemented }] },
    options,
  );
}

test("reports length, setter, data property and constant differences", () => {
  const { findings, checked } = compare(
    [
      idl("run", "operation", { arguments: [argument(), argument(true)] }),
      idl("name", "attribute", { readonly: true }),
      idl("value", "attribute", { readonly: false }),
      idl("width", "attribute", { readonly: false }),
      idl("LIMIT", "constant", { value: "0x10" }),
    ],
    [
      koko("run", "operation", operation(2)),
      koko("name", "attribute", accessor("set")),
      koko("value", "attribute", accessor("null")),
      koko("width", "constant", { factory: "bridge.property" }),
      koko("LIMIT", "constant", { factory: "bridge.property", value: "15" }),
    ],
  );
  assert.equal(checked, 4);
  assert.deepEqual(findings.map((f) => [f.rule, f.member]), [
    ["constant-value", "LIMIT"], ["kind", "width"], ["length", "run"], ["setter-missing", "value"], ["setter-unexpected", "name"],
  ]);
  assert.match(renderMarkdown({ findings, checked, unchecked: [] }), /\| Thing\.run \| 1 \| 2 \| Thing\.zig:1 \|/);
});

test("accepts overloads, stringifiers and readonly attributes that forward writes", () => {
  const { findings, unchecked } = compare(
    [
      idl("scroll", "operation", { arguments: [argument(true)] }),
      idl("scroll", "operation", { arguments: [argument(), argument()] }),
      idl("style", "attribute", { readonly: true, extendedAttributes: [{ name: "PutForwards" }] }),
      idl("toString", "stringifier"),
      idl("far", "operation"),
    ],
    [
      koko("scroll", "operation", operation(0)),
      koko("style", "attribute", accessor("set")),
      koko("toString", "operation", operation(0)),
      koko("far", "operation", operation(null)),
    ],
  );
  assert.deepEqual(findings, []);
  assert.deepEqual(unchecked.map((u) => u.member), ["far"]);
});

test("does not judge a length that may come from another function", () => {
  const binding = { factory: "bridge.function", static: false, target: "Thing.run", arity: { value: 3, source: "zig-signature" } };
  const { findings, unchecked } = compare([idl("run", "operation")], [koko("run", "operation", binding)], { isAmbiguous: () => true });
  assert.deepEqual(findings, []);
  assert.equal(unchecked.length, 1);
});
