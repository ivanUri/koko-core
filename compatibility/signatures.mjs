#!/usr/bin/env node
// Compares the shape of Koko's JsApi declarations with WebIDL. Reads source
// only: nothing is built or run, and nothing is added to the Koko binary.
// Missing members are reported by `coverage`; this checks the members that exist.
import { existsSync, readFileSync } from "node:fs";
import { resolve, join } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { buildWebIDLInventory } from "./webidl/inventory.mjs";
import { buildKokoInventory } from "./inventory/koko-api-inventory.mjs";
import { writeText, writeJson } from "./lib/io.mjs";

// Obsolete specifications in WebRef that redeclare current interfaces and would
// otherwise win over them, dropping attributes such as PutForwards.
const OBSOLETE_FILES = ["DOM-Style.idl"];

// Attributes that are readonly in IDL but still have a setter in browsers.
const SETTABLE_READONLY = ["Replaceable", "PutForwards", "LegacyLenientSetter"];

const hasSetter = (binding) => !!binding.setter && binding.setter !== "null";
const attributeNames = (member) => (member.extendedAttributes ?? []).map((a) => a.name);

/** Function `length`: arguments before the first optional or variadic one. */
function requiredArguments(member) {
  const index = member.arguments.findIndex((a) => a.optional || a.variadic);
  return index === -1 ? member.arguments.length : index;
}

function literalNumber(value) {
  if (typeof value === "number") return value;
  if (typeof value !== "string" || !/^-?(0x[0-9a-fA-F]+|\d+)$/.test(value)) return null;
  return value.startsWith("-") ? -Number(value.slice(1)) : Number(value);
}

/**
 * @param isAmbiguous whether the length read from a signature may belong to
 *   another function of the same name.
 * @returns {{findings: object[], checked: number, unchecked: object[]}}
 * `unchecked` lists members whose Koko shape cannot be read from the source.
 */
export function compareSignatures(expected, actual, { isAmbiguous = () => false } = {}) {
  const declared = new Map();
  for (const member of expected.members) {
    if (member.applicable === false || !member.name) continue;
    const key = member.interface + "." + member.name;
    declared.set(key, [...(declared.get(key) ?? []), member]);
  }
  const interfaceNames = new Set(expected.definitions.filter((d) => d.kind === "interface" && d.applicable !== false).map((d) => d.name));

  const findings = [], unchecked = [];
  let checked = 0;
  for (const api of actual.interfaces) {
    if (!api.exposure.includes("Window") || !interfaceNames.has(api.name)) continue;
    for (const member of [...api.constructors, ...api.members]) {
      const name = member.kind === "constructor" ? "constructor" : member.name;
      const idl = declared.get(api.name + "." + name);
      if (!idl || member.signals?.wptOnly) continue;
      const binding = member.binding;
      const report = (rule, expectedValue, actualValue) => findings.push({
        rule, interface: api.name, member: name, expected: expectedValue, actual: actualValue,
        file: member.source.file, line: member.source.start.line,
      });
      const skip = (reason) => unchecked.push({ interface: api.name, member: name, reason });

      const kinds = new Set(idl.map((m) => m.kind));
      if (member.kind === "operation" || member.kind === "constructor") {
        const overloads = idl.filter((m) => m.kind === member.kind);
        if (!overloads.length) {
          // A stringifier is implemented as a `toString` operation.
          if (!(name === "toString" && kinds.has("stringifier"))) report("kind", [...kinds].join("/"), member.kind);
          continue;
        }
        if (member.kind === "operation" && !overloads.some((m) => !!m.static === !!binding.static)) {
          report("static", !!overloads[0].static, !!binding.static);
          continue;
        }
        const sameStatic = member.kind === "operation" ? overloads.filter((m) => !!m.static === !!binding.static) : overloads;
        const length = Math.min(...sameStatic.map(requiredArguments));
        if (binding.arity?.value == null) { skip("length is not readable from the source"); continue; }
        if (binding.arity.source === "zig-signature" && isAmbiguous(member)) { skip("several functions in the file share the name"); continue; }
        checked++;
        if (binding.arity.value !== length) report("length", length, binding.arity.value);
      } else if (member.kind === "attribute") {
        const attribute = idl.find((m) => m.kind === "attribute");
        if (!attribute) {
          // `bridge.attribute` also declares values that IDL calls constants.
          if (!kinds.has("constant")) report("kind", [...kinds].join("/"), "data property");
          continue;
        }
        checked++;
        if (!!attribute.static !== !!binding.static) report("static", !!attribute.static, !!binding.static);
        if (binding.factory !== "bridge.accessor") continue;
        const settable = !attribute.readonly || attributeNames(attribute).some((a) => SETTABLE_READONLY.includes(a));
        if (settable && !hasSetter(binding)) report("setter-missing", "setter", "none");
        if (!settable && hasSetter(binding)) report("setter-unexpected", "readonly", binding.setter);
      } else if (member.kind === "constant") {
        const constant = idl.find((m) => m.kind === "constant");
        if (!constant) { report("kind", [...kinds].join("/"), "constant"); continue; }
        const want = literalNumber(constant.value), got = literalNumber(binding.value);
        if (want === null || got === null) { skip("constant value is not a literal"); continue; }
        checked++;
        if (want !== got) report("constant-value", want, got);
      }
    }
  }
  const order = (a, b) => (a.rule + a.interface + a.member).localeCompare(b.rule + b.interface + b.member);
  return { findings: findings.sort(order), checked, unchecked };
}

/** The inventory takes the last `fn` of a name in the file, so require one. */
export function sharedName(root) {
  const sources = new Map();
  return (member) => {
    const name = member.binding.target?.match(/([A-Za-z_]\w*)\s*$/)?.[1];
    if (!name) return false;
    const path = join(root, member.source.file);
    if (!sources.has(path)) sources.set(path, readFileSync(path, "utf8"));
    return (sources.get(path).match(new RegExp(`\\bfn\\s+${name}\\s*\\(`, "g"))?.length ?? 0) > 1;
  };
}

export function renderMarkdown({ findings, checked, unchecked }) {
  const rules = {};
  for (const finding of findings) (rules[finding.rule] ??= []).push(finding);
  return ["# Koko JsApi signatures against WebIDL (Window)", "",
    `Checked ${checked} members; ${findings.length} differences; ${unchecked.length} not readable from source.`,
    "A difference is a lead to verify against the specification and Chromium, not a proven defect.", "",
    "| Rule | Count |", "| --- | ---: |",
    ...Object.entries(rules).map(([rule, list]) => `| ${rule} | ${list.length} |`),
    ...Object.entries(rules).flatMap(([rule, list]) => ["", `## ${rule}`, "",
      "| Member | IDL | Koko | Source |", "| --- | --- | --- | --- |",
      ...list.map((f) => `| ${f.interface}.${f.member} | ${f.expected} | ${String(f.actual).replaceAll("|", "\\|")} | ${f.file}:${f.line} |`)]),
    ""].join("\n");
}

if (process.argv[1] && import.meta.url === pathToFileURL(resolve(process.argv[1])).href) {
  const root = fileURLToPath(new URL("../", import.meta.url));
  const [input = join(root, "compatibility/upstream/webref/ed/idl"), output = join(root, "coverage-results/signatures")] = process.argv.slice(2);
  if (!existsSync(input)) {
    console.error("IDL directory missing: " + input + "\nRun npm run coverage:init first.");
    process.exit(2);
  }
  const result = compareSignatures(
    await buildWebIDLInventory({ root: input, source: "webref", exclude: OBSOLETE_FILES }),
    await buildKokoInventory({ root }),
    { isAmbiguous: sharedName(root) },
  );
  await writeJson(join(output, "signatures.json"), result);
  await writeText(join(output, "signatures.md"), renderMarkdown(result));
  const counts = {};
  for (const finding of result.findings) counts[finding.rule] = (counts[finding.rule] ?? 0) + 1;
  console.log(JSON.stringify({ checked: result.checked, differences: result.findings.length, unchecked: result.unchecked.length, counts, report: join(output, "signatures.md") }, null, 2));
}
