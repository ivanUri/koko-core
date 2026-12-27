import assert from "node:assert/strict";
import test from "node:test";
import { buildContractPlan, renderContractHtml } from "../bindings/contracts.mjs";

test("generated contract plan keeps runtime definitions and member contracts deterministic", () => {
  const plan = buildContractPlan({
    source: "fixture",
    context: "Window",
    definitions: [
      {
        id: "webref/interface/FixtureApi",
        kind: "interface",
        name: "FixtureApi",
        applicable: true,
        exposure: { contexts: ["Window"], secureContext: false },
        implementation: { ownerKind: "generated" },
      },
      {
        id: "webref/dictionary/NotRuntime",
        kind: "dictionary",
        name: "NotRuntime",
        applicable: true,
        implementation: { ownerKind: "generated" },
      },
      {
        id: "webref/namespace/FixtureNamespace",
        kind: "namespace",
        name: "FixtureNamespace",
        applicable: true,
        exposure: { contexts: ["Window"], secureContext: false },
        implementation: { ownerKind: "generated" },
      },
    ],
    members: [
      {
        id: "interface/FixtureApi/constructor/constructor",
        interface: "FixtureApi",
        kind: "constructor",
        arguments: [{ name: "required", optional: false, variadic: false }],
      },
      {
        id: "interface/FixtureApi/attribute/value",
        interface: "FixtureApi",
        kind: "attribute",
        name: "value",
        readonly: true,
        returnType: "DOMString?",
      },
      {
        id: "interface/FixtureApi/attribute/optionalFlag",
        interface: "FixtureApi",
        kind: "attribute",
        name: "optionalFlag",
        returnType: "boolean?",
      },
      {
        id: "interface/FixtureApi/attribute/optionalCount",
        interface: "FixtureApi",
        kind: "attribute",
        name: "optionalCount",
        returnType: "unsigned long?",
      },
      {
        id: "interface/FixtureApi/attribute/items",
        interface: "FixtureApi",
        kind: "attribute",
        name: "items",
        returnType: "sequence<DOMString>?",
      },
      {
        id: "interface/FixtureApi/attribute/details",
        interface: "FixtureApi",
        kind: "attribute",
        name: "details",
        returnType: "object?",
      },
      {
        id: "interface/FixtureApi/operation/run",
        interface: "FixtureApi",
        kind: "operation",
        name: "run",
        arguments: [],
      },
    ],
  });

  assert.equal(plan.definitions.length, 2);
  assert.deepEqual(plan.definitions[0].constructorArity, { min: 1, max: 1 });
  const members = Object.fromEntries(plan.definitions[0].members.map((member) => [member.name, member]));
  assert.deepEqual(Object.keys(members).sort(), ["details", "items", "optionalCount", "optionalFlag", "run", "value"].sort());
  assert.equal(members.value.shape, "string");
  assert.equal(members.optionalFlag.shape, "boolean");
  assert.equal(members.optionalCount.shape, "number");
  assert.equal(members.items.shape, "sequence");
  assert.equal(members.details.shape, "object");
  assert.match(renderContractHtml(plan), /generated_contracts/);
  assert.match(renderContractHtml(plan), /Array\.isArray/);
  assert.match(renderContractHtml(plan), /FixtureApi/);
  assert.match(renderContractHtml(plan), /namespace object/);
});
