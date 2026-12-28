#!/usr/bin/env node
import { mkdir, readFile, writeFile } from "node:fs/promises";
import { dirname, resolve } from "node:path";

const root = resolve(new URL("../..", import.meta.url).pathname);
const runtimeKinds = new Set(["interface", "callback-interface", "namespace"]);
const memberKinds = new Set(["attribute", "operation", "constant", "iterable", "async-iterable", "maplike", "setlike", "stringifier", "callable"]);

function ownerMatches(member, definition) {
  const owner = member.interface ?? member.interfaceName ?? member.interface_id;
  if (owner === definition.name) return true;
  return typeof member.id === "string" && member.id.startsWith(`${definition.kind}/${definition.name}/`);
}

function requiredArity(member) {
  return (member.arguments ?? []).filter((argument) => !argument.optional && !argument.variadic).length;
}

function constructorArity(members) {
  const constructors = members.filter((member) => member.kind === "constructor");
  const arities = constructors.length ? constructors.map(requiredArity) : [0];
  return { min: Math.min(...arities), max: Math.max(...arities) };
}

function stableMembers(members) {
  const seen = new Set();
  return members
    .filter((member) => memberKinds.has(member.kind) && member.name)
    .sort((a, b) => `${a.kind}/${a.name}/${a.static}`.localeCompare(`${b.kind}/${b.name}/${b.static}`))
    .filter((member) => {
      const key = `${member.kind}/${member.name}/${Boolean(member.static)}`;
      if (seen.has(key)) return false;
      seen.add(key);
      return true;
    })
    .map((member) => ({
      id: member.id,
      name: member.name,
      kind: member.kind,
      static: Boolean(member.static),
      readonly: Boolean(member.readonly),
      returnType: member.returnType ?? member.type ?? null,
      requiredArity: requiredArity(member),
      shape: returnShape(member.returnType ?? member.type),
    }));
}

function returnShape(type) {
  // Nullable WebIDL values keep the conversion shape of their inner type.
  // Treating `DOMString?` (and the equivalent nullable primitive/generic
  // forms) as an opaque value silently skips the contract probe.
  const value = String(type ?? "").replace(/\?$/, "");
  if (/^Promise(?:<|$)/.test(value)) return "promise";
  if (value === "undefined" || value === "void" || value === "") return "void";
  if (value === "boolean") return "boolean";
  if (/^(?:DOMString|USVString|ByteString|CSSOMString)$/.test(value)) return "string";
  if (/^(?:unrestricted)?(?:double|float|long|short|byte|bigint|unsigned)/.test(value)) return "number";
  if (/^(?:sequence|FrozenArray|ObservableArray)</.test(value)) return "sequence";
  if (value === "object" || value === "any" || /^record</.test(value)) return "object";
  return "value";
}

export function buildContractPlan(manifest) {
  const definitions = (manifest.definitions ?? [])
    .filter((definition) => runtimeKinds.has(definition.kind))
    .filter((definition) => definition.applicable !== false)
    .filter((definition) => definition.implementation?.ownerKind === "generated")
    .sort((a, b) => a.id.localeCompare(b.id));
  const members = manifest.members ?? [];
  return {
    schemaVersion: 1,
    kind: "koko-generated-contract-plan",
    source: manifest.source ?? "webref",
    context: manifest.context ?? "Window",
    contentHash: manifest.contentHash ?? null,
    definitions: definitions.map((definition) => {
      const ownMembers = members.filter((member) => ownerMatches(member, definition));
      return {
        id: definition.id,
        name: definition.name,
        kind: definition.kind,
        namespace: definition.kind === "namespace",
        secureContext: Boolean(definition.exposure?.secureContext),
        exposureContexts: definition.exposure?.contexts ?? [],
        family: (definition.inheritanceChain ?? []).includes("Event") ? "event" : "generic",
        constructable: ownMembers.some((member) => member.kind === "constructor"),
        constructorArity: constructorArity(ownMembers),
        members: stableMembers(ownMembers),
      };
    }),
  };
}

export function renderContractHtml(plan) {
  const cases = JSON.stringify(plan.definitions);
  return `<!doctype html>
<meta charset="utf-8">
<title>generated Web API contracts</title>
<body id="pending"></body>
<script id="generated_contracts">
  const cases = ${cases};
  const failures = [];
  const unsupported = [];
  const results = [];
  const testing = {
    assertOk() { return document.body.id === 'pass'; },
    printTimeoutState() { console.log(document.body.textContent); },
    failureState() { return document.body.textContent; },
    timeoutState() { return document.body.textContent; },
  };

  const addFailure = (definition, member, reason) => {
    const item = { definition, member: member ?? null, reason };
    failures.push(item);
    results.push({ ...item, status: 'failed' });
  };
  const addUnsupported = (definition, reason) => {
    const item = { definition, member: null, reason };
    unsupported.push(item);
    results.push({ ...item, status: 'unsupported' });
  };
  const addPass = (definition, member, status, reason) => {
    results.push({ definition, member: member ?? null, status, reason });
  };
  const matchesShape = (shape, value, returnType) => {
    if (value === null && String(returnType ?? '').trim().endsWith('?')) return true;
    if (shape === 'value' || shape === 'void') return true;
    if (shape === 'boolean') return typeof value === 'boolean';
    if (shape === 'number') return typeof value === 'number';
    if (shape === 'string') return typeof value === 'string';
    if (shape === 'sequence') return Array.isArray(value);
    if (shape === 'object') return value !== null && (typeof value === 'object' || typeof value === 'function');
    if (shape === 'promise') return value && typeof value.then === 'function';
    return false;
  };

  for (const definition of cases) {
    const Type = window[definition.name];
    const isNamespace = definition.namespace;
    const isRuntimeObject = isNamespace
      ? Type !== null && (typeof Type === 'object' || typeof Type === 'function')
      : typeof Type === 'function';
    if (!isRuntimeObject) {
      if (!definition.exposureContexts.includes('Window') || definition.secureContext) {
        addUnsupported(definition.name, definition.secureContext ? 'secure-context exposure' : 'not exposed in Window');
      } else {
        addFailure(definition.name, null, isNamespace ? 'generated namespace object is not installed on Window' : 'generated constructor is not installed on Window');
      }
      continue;
    }
    if (isNamespace) {
      addPass(definition.name, null, 'contract_pass', 'namespace object');
    } else {
      if (!Type.prototype || typeof Type.prototype !== 'object') {
        addFailure(definition.name, null, 'constructor has no prototype object');
        continue;
      }
      if (Type.length < definition.constructorArity.min || Type.length > definition.constructorArity.max) {
        addFailure(definition.name, null, 'constructor length outside overload range: expected ' + definition.constructorArity.min + '..' + definition.constructorArity.max + ', got ' + Type.length);
      } else {
        addPass(definition.name, null, 'contract_pass', 'constructor and prototype');
      }
    }
    for (const member of definition.members) {
      const target = isNamespace || member.static ? Type : Type.prototype;
      if (member.kind === 'iterable' || member.kind === 'async-iterable') {
        const symbol = member.kind === 'async-iterable' ? Symbol.asyncIterator : Symbol.iterator;
        if (typeof target[symbol] !== 'function') {
          addFailure(definition.name, member.kind, 'collection iterator symbol is missing from prototype');
        } else {
          addPass(definition.name, member.kind, 'surface_pass', 'collection iterator symbol');
        }
        continue;
      }
      if (member.kind === 'maplike' || member.kind === 'setlike') {
        const names = member.kind === 'maplike'
          ? ['size', 'get', 'has', 'delete', 'clear', 'entries', 'keys', 'values', 'forEach']
          : ['size', 'add', 'has', 'delete', 'clear', 'entries', 'keys', 'values', 'forEach'];
        for (const name of names) {
          if (!(name in target)) addFailure(definition.name, name, member.kind + ' member is missing from prototype');
        }
        if (names.every((name) => name in target)) addPass(definition.name, member.kind, 'surface_pass', member.kind + ' surface');
        continue;
      }
      if (!(member.name in target)) {
        addFailure(definition.name, member.name, 'member is missing from ' + (member.static ? 'constructor' : 'prototype'));
        continue;
      }
      if (member.kind === 'operation' && typeof target[member.name] !== 'function') {
        addFailure(definition.name, member.name, 'operation is not callable');
        continue;
      }
      addPass(definition.name, member.name, 'surface_pass', member.kind);
    }

    if (isNamespace || definition.family === 'event') {
      if (isNamespace) addUnsupported(definition.name, 'namespace has no constructor conversion probe');
      continue;
    }
    if (!definition.constructable) {
      addUnsupported(definition.name, 'no WebIDL constructor for conversion probe');
      continue;
    }
    if (Type.length > 0) {
      addUnsupported(definition.name, 'conversion probe requires constructor arguments');
      continue;
    }
    let instance = null;
    try {
      instance = new Type(...Array(Type.length).fill(undefined));
    } catch (error) {
      addUnsupported(definition.name, 'constructor requires semantic arguments: ' + String(error));
    }
    for (const member of definition.members) {
      if (!instance || !['attribute', 'operation'].includes(member.kind)) continue;
      const target = member.static ? Type : instance;
      const valueTarget = member.static ? Type : instance;
      try {
        let value;
        if (member.kind === 'operation') {
          value = target[member.name](...Array(member.requiredArity).fill(undefined));
        } else {
          value = valueTarget[member.name];
        }
        const shapeOk = matchesShape(member.shape, value, member.returnType);
        if (!shapeOk) {
          addFailure(definition.name, member.name, 'conversion shape mismatch: expected ' + member.shape + ', got ' + typeof value);
        } else if (member.shape !== 'value' && member.shape !== 'void') {
          addPass(definition.name, member.name, 'contract_pass', 'conversion:' + member.shape);
        }
      } catch (error) {
        addFailure(definition.name, member.name, 'conversion probe threw: ' + String(error));
      }
    }
  }

  const report = {
    schemaVersion: 1,
    kind: 'koko-generated-contract-runtime-report',
    counts: {
      definitions: cases.length,
      cases: results.length,
      passed: results.filter((item) => item.status.endsWith('_pass')).length,
      failed: failures.length,
      unsupported: unsupported.length,
    },
    failures,
    unsupported,
    results,
  };
  window.__kokoContractReport = report;
  document.body.id = failures.length ? 'fail' : 'pass';
  document.body.textContent = JSON.stringify(report);
</script>
`;
}

export async function writeContractArtifacts({ manifest, html, report }) {
  const source = typeof manifest === "string"
    ? JSON.parse(await readFile(manifest, "utf8"))
    : manifest;
  const plan = buildContractPlan(source);
  const htmlPath = resolve(html);
  const reportPath = resolve(report);
  await mkdir(dirname(htmlPath), { recursive: true });
  await mkdir(dirname(reportPath), { recursive: true });
  await writeFile(htmlPath, renderContractHtml(plan));
  await writeFile(reportPath, JSON.stringify({
    ...plan,
    execution: {
      status: "not-run",
      note: "This is the generated worklist. Runtime status is emitted by generated_contracts.html as window.__kokoContractReport.",
    },
  }, null, 2) + "\n");
  return { definitions: plan.definitions.length, cases: plan.definitions.reduce((count, definition) => count + definition.members.length + 1, 0), html: htmlPath, report: reportPath };
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const [manifest, html = "src/browser/tests/regression/generated_contracts.html", report = "compatibility/reports/generated-contract-worklist.json"] = process.argv.slice(2);
  if (!manifest) throw new Error("Usage: contracts.mjs <generated_manifest.json> [html] [report]");
  process.stdout.write(`${JSON.stringify(await writeContractArtifacts({ manifest, html, report }), null, 2)}\n`);
}
