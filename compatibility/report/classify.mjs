import { API_STATUSES, CATEGORIES, countBy, emptyCompatibilityReport, stableId } from "../lib/model.mjs";

function membersFor(inventory, definition) {
  // Different declaration kinds can share a name in the aggregated WebRef
  // corpus (e.g. modern DOMImplementation and a legacy DOM-Style typedef).
  // Match the declaration owner, not the display name.
  if (definition.id) return inventory.members.filter(member => member.interfaceId === definition.id);
  // Legacy hand-authored inventories may lack declaration identifiers.
  return inventory.members.filter(member => !member.interfaceId && member.interface === definition.name);
}

function actualInterface(actual, name) {
  return actual.interfaces?.find((item) => item.name === name) ?? actual.globals?.find((item) => item.name === name && item.present) ?? null;
}

function actualMember(actual, member) {
  const api=actualInterface(actual,member.interface);
  return [...(api?.members??[]),...(api?.constructors??[])].find(candidate=>{
    if (member.kind === "stringifier") return candidate.kind === "operation" && candidate.name === "toString";
    if (member.kind === "iterable" || member.kind === "async-iterable") {
      return candidate.kind === "iterator" && candidate.name === (member.kind === "async-iterable" ? "symbol_async_iterator" : "symbol_iterator");
    }
    if (member.kind === "special-operation") {
      const index = { getter: 0, setter: 1, deleter: 2 }[member.special];
      const factory = candidate.binding?.factory;
      const targets = candidate.binding?.targets ?? [];
      const target = factory === "bridge.indexedWithSetterDeleter"
        ? targets[{ 0: 0, 1: 2, 2: 3 }[index]]
        : factory === "bridge.namedIndexed"
          ? targets[index]
          : candidate.kind === "namedIndexed"
            ? targets[index]
            : factory === "bridge.indexed"
              ? index === 0 ? targets[0] : null
              : null;
      return ["indexed", "indexedWithSetterDeleter", "namedIndexed"].includes(candidate.kind) &&
        !!target && target !== "null";
    }
    if(candidate.kind&&candidate.kind!==member.kind) return false;
    if(member.kind==="constructor") return candidate.kind==="constructor"||candidate.name==="constructor";
    if(candidate.name!==member.name) return false;
    const isStatic=candidate.binding?.static??candidate.static;
    return typeof isStatic!=="boolean"||isStatic===!!member.static;
  })??null;
}

function isGeneratedStub(value) {
  const file = value?.source?.file ?? "";
  return file.includes("/generated_stubs/") || file.includes("/modules/webref/") ||
    (file.includes("/modules/") && file.includes("/generated/"));
}

function memberPresent(actual,member) {
  const api=actualInterface(actual,member.interface);
  if(!api||api.present===false) return false;
  if(actualMember(actual,member)) return true;
  const descriptors=member.static?api.descriptors:api.prototype?.descriptors;
  return Boolean(descriptors&&Object.hasOwn(descriptors,member.name));
}

// Known legacy placement in Koko. Evidence only: a subclass declaration
// does not satisfy an own member on Document.prototype.
const htmlDocumentMembers = new Set(["body", "head", "forms", "images", "links", "location", "scripts"]);
function placementCandidate(actual, member) {
  if (member.interface !== "Document" || member.kind !== "attribute" || member.static ||
      !htmlDocumentMembers.has(member.name)) return null;
  const api = actualInterface(actual, "HTMLDocument");
  const binding = actualMember(actual, { ...member, interface: "HTMLDocument" });
  if (!binding || !api?.prototypeChain?.includes("Document") ||
      !api.exposure?.includes("Window")) return null;
  return { owner: "HTMLDocument", bindingSource: binding.source ?? null,
    reason: "Subclass binding found; verify live document and WebIDL placement before implementing" };
}

function resultStatus({ present, verified, meaningful, unsupported = false, incorrect = false, partial = false }) {
  if (unsupported) return "UNSUPPORTED_BY_DESIGN";
  if (incorrect) return "INCORRECT";
  if (!present) return "MISSING";
  if (!meaningful) return "STUB";
  if (verified) return "IMPLEMENTED_VERIFIED";
  if (partial) return "PARTIAL";
  return "IMPLEMENTED_UNVERIFIED";
}

export function classifyInventory({ expected, actual, behavior = [], unsupported = [] }) {
  const unsupportedSet = new Set(unsupported.map((item) => item.id ?? item));
  const behaviorById = new Map(behavior.map((item) => [item.id, item]));
  const apis = [];
  for (const definition of expected.definitions) {
    const interfaceLike = ["interface", "interface-mixin", "namespace", "callback-interface"].includes(definition.kind);
    const actualDef = actual.interfaces?.find((item) => item.name === definition.name);
    const interfaceId = stableId([expected.source, definition.kind, definition.name]);
    if (!interfaceLike) {
      apis.push({
        id: interfaceId,
        kind: "type-definition",
        name: definition.name,
        category: definition.category,
        context: definition.context,
        source: definition.source,
        status: unsupportedSet.has(interfaceId) ? "UNSUPPORTED_BY_DESIGN" : "UNKNOWN",
        presence: null,
        binding: "UNKNOWN",
        behavior: "UNKNOWN",
        coverage: "UNKNOWN",
        evidence: { expected: definition.id, actual: null, reason: "Type conversion inventory is not available from JsApi registration alone" },
      });
      for (const member of membersFor(expected, definition)) {
        apis.push({
          id: member.id,
          kind: member.kind,
          name: `${definition.name}.${member.name ?? member.kind}`,
          interface: definition.name,
          category: member.category,
          context: member.context,
          source: member.source,
          status: unsupportedSet.has(member.id) ? "UNSUPPORTED_BY_DESIGN" : "UNKNOWN",
          presence: null,
          binding: "UNKNOWN",
          behavior: "UNKNOWN",
          coverage: "UNKNOWN",
          evidence: { expected: member.id, actual: null, reason: "Type conversion inventory is not available from JsApi registration alone" },
        });
      }
      continue;
    }
    const outOfScope=definition.applicable===false;
    const interfaceResult = {
      id: interfaceId,
      kind: "interface",
      name: definition.name,
      category: definition.category,
      context: definition.context,
      source: definition.source,
      status: definition.kind === "interface-mixin" || outOfScope
        ? (unsupportedSet.has(interfaceId) ? "UNSUPPORTED_BY_DESIGN" : "NOT_APPLICABLE")
        : resultStatus({ present: Boolean(actualDef), verified: false, meaningful: Boolean(actualDef) && !isGeneratedStub(actualDef), unsupported: unsupportedSet.has(interfaceId) }),
      presence: outOfScope||definition.kind==="interface-mixin"?null:Boolean(actualDef), binding: "UNKNOWN", behavior: "UNKNOWN", coverage: "UNKNOWN",
      evidence: { expected: definition.id, actual: actualDef?.source ?? null, ...(isGeneratedStub(actualDef) ? { stub: true } : {}) },
    };
    apis.push(interfaceResult);
    for (const member of membersFor(expected, definition)) {
      const behaviorResult = behaviorById.get(member.id);
      const memberOutOfScope=outOfScope||member.applicable===false||definition.kind==="interface-mixin";
      const memberActual = memberPresent(actual, member);
      const implementation = actualMember(actual, member);
      const generatedStub = isGeneratedStub(actualDef) || isGeneratedStub(implementation);
      const candidate = !memberActual && !memberOutOfScope ? placementCandidate(actual, member) : null;
      // An iterator/interceptor is evidence of a binding, not evidence that
      // generated methods, conversion or special operation semantics conform.
      const partial = !!implementation && ["iterable", "async-iterable", "special-operation"].includes(member.kind);
      const meaningful = generatedStub ? false : actualDef?.stubMembers
        ? !actualDef.stubMembers.includes(member.name)
        : implementation ? !implementation.signals?.noop && !implementation.signals?.unsupported : memberActual;
      apis.push({
        id: member.id,
        kind: member.kind,
        name: `${definition.name}.${member.name ?? member.kind}`,
        interface: definition.name,
        category: member.category,
        context: member.context,
        source: member.source,
        status: memberOutOfScope
          ? (unsupportedSet.has(member.id) ? "UNSUPPORTED_BY_DESIGN" : "NOT_APPLICABLE")
          : resultStatus({
            present: memberActual,
            verified: behaviorResult?.status === "PASS",
            meaningful,
            partial,
            incorrect: behaviorResult?.status === "FAIL",
            unsupported: unsupportedSet.has(member.id),
          }),
        presence: memberOutOfScope?null:memberActual,
        binding: behaviorResult?.binding ?? "UNKNOWN",
        behavior: behaviorResult?.status ?? "UNKNOWN",
        coverage: memberOutOfScope?"UNKNOWN":behaviorResult&&["PASS","FAIL","TIMEOUT","CRASH"].includes(behaviorResult.status)?"TESTED":"UNTESTED",
        evidence: { expected: member.id, actual: memberActual ? definition.name : null,
          bindingSource: implementation?.source ?? null,
          ...(generatedStub ? { stub: true } : {}),
          ...(candidate ? { placementCandidate: candidate, reviewAction: "VERIFY_RUNTIME_PLACEMENT" } : {}),
          ...(partial ? { reason: "Composite binding detected; generated surface and behavior require runtime verification" } : {}) },
      });
    }
  }
  apis.sort((a, b) => a.id.localeCompare(b.id));
  return apis;
}

export function buildReport({ expected, actual, behavior = [], tests = [], metadata = {}, unsupported = [] }) {
  const report = emptyCompatibilityReport({ ...metadata, expectedSource: expected.source, actualSource: actual.source ?? "koko" });
  report.scope = {
    contexts: [...new Set(expected.definitions.map((item) => item.context).filter(Boolean))].sort(),
    categories: [...new Set(expected.definitions.map((item) => item.category).filter(Boolean))].sort(),
    sources: [expected.source, actual.source ?? "koko"].sort(),
  };
  report.apis = classifyInventory({ expected, actual, behavior, unsupported });
  report.tests = tests;
  const apiCount = report.apis.length;
  const verified = report.apis.filter((api) => api.status === "IMPLEMENTED_VERIFIED").length;
  report.metrics = {
    api: {
      expected: apiCount,
      comparable: report.apis.filter(a=>a.presence!==null&&a.status!=="NOT_APPLICABLE"&&a.status!=="UNSUPPORTED_BY_DESIGN").length,
      notApplicable: report.apis.filter(a=>a.status==="NOT_APPLICABLE").length,
      byStatus: countBy(report.apis, "status"),
      presence: report.apis.filter((api) => api.presence).length,
      bindingCorrect: report.apis.filter((api) => api.binding === "PASS").length,
      behaviorVerified: verified,
      coverageTested: report.apis.filter((api) => api.coverage === "TESTED").length,
    },
    tests: {
      total: tests.length,
      byStatus: countBy(tests, "status"),
      passed: tests.filter((test) => test.status === "PASS").length,
    },
    categories: Object.fromEntries(CATEGORIES.map((category) => [category, {
      total: report.apis.filter((api) => api.category === category).length,
      byStatus: countBy(report.apis.filter((api) => api.category === category), "status"),
    }]).filter(([, value]) => value.total > 0)),
  };
  return report;
}

export function validateReport(report) {
  const seen=new Set();
  for(const api of report.apis??[]) {
    if(!API_STATUSES.includes(api.status)) throw new Error("Invalid API status "+api.status);
    if(!api.id||seen.has(api.id)) throw new Error("Duplicate or missing API id: "+api.id);
    seen.add(api.id);
  }
  return report;
}
