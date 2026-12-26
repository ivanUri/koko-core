#!/usr/bin/env node
// Generate only explicitly approved bindings backed by existing native helpers.
import { promises as fs } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { execFileSync } from "node:child_process";
import { buildWebIDLInventory } from "../webidl/inventory.mjs";
import { verifyUpstreamLock } from "../upstream/lock.mjs";

const root = fileURLToPath(new URL("../../", import.meta.url));
const begin = "    // BEGIN GENERATED WEBIDL BINDINGS";
const end = "    // END GENERATED WEBIDL BINDINGS";
const ident = /^[A-Za-z_][A-Za-z0-9_]*$/;
const fail = message => { throw new Error(message); };

function descriptor(member) {
  return typeof member === "string" ? {name:member,type:"DOMString",attribute:member} : member;
}
function validMember(member,version) {
  if (typeof member === "string") return /^[a-z][a-z0-9]*$/.test(member);
  return version === 2 && member && Object.keys(member).sort().join(",") === "attribute,name,type" &&
    /^[A-Za-z][A-Za-z0-9]*$/.test(member.name) && /^[a-z][a-z0-9-]*$/.test(member.attribute) &&
    ["DOMString","boolean"].includes(member.type);
}
function annotated(value) {
  if (Array.isArray(value)) return value.some(annotated);
  return !!value && (!!value.extendedAttributes?.length || !!value.children?.some(annotated));
}

export function validatePolicy(policy) {
  if (![1,2].includes(policy?.schemaVersion) || policy.context !== "Window" ||
      !/^[a-f0-9]{40}$/.test(policy.webrefCommit ?? "") ||
      !Array.isArray(policy.groups) || !policy.groups.length) fail("Invalid binding policy");
  const files = new Set(), interfaces = new Set();
  for (const group of policy.groups) {
    if (!ident.test(group.interface ?? "") || !ident.test(group.zigType ?? "") ||
        group.file !== "src/core/webapi/modules/element/html/" + group.zigType + ".zig" ||
        !Array.isArray(group.members) || !group.members.length ||
        group.members.some(member => !validMember(member,policy.schemaVersion)) ||
        new Set(group.members.map(member=>descriptor(member).name)).size !== group.members.length ||
        files.has(group.file) || interfaces.has(group.interface)) fail("Invalid or duplicate binding group");
    files.add(group.file);
    interfaces.add(group.interface);
  }
  return policy;
}

// Support writable non-null DOMString and boolean [Reflect] attributes,
// with explicit aliases and no special conversion or reflection semantics.
// CEReactions is accepted because these declarations preserve an existing
// native mutation path; the generator itself does not implement reactions.
export function verifyInventory(policy, inventory) {
  validatePolicy(policy);
  if (inventory?.kind !== "webidl-inventory" || inventory.context !== policy.context ||
      !Array.isArray(inventory.definitions)) fail("Expected Window WebIDL inventory");
  for (const group of policy.groups) {
    const defs = inventory.definitions.filter(d => d.kind === "interface" && d.name === group.interface && d.applicable === true);
    if (defs.length !== 1) fail("Missing or ambiguous interface: " + group.interface);
    for (const entry of group.members) {
      const {name,type,attribute} = descriptor(entry);
      const members = defs[0].members.filter(m => m.name === name);
      const m = members[0], attrs = m?.extendedAttributes ?? [];
      const reflect = attrs.filter(a=>a.name==="Reflect");
      const contentName = reflect[0]?.value === undefined ? name.toLowerCase() :
        String(reflect[0].value).replace(/^"|"$/g,"");
      if (members.length !== 1 || m.kind !== "attribute" || m.type !== type ||
          m.static || m.readonly || m.applicable !== true || m.exposure?.secureContext ||
          reflect.length !== 1 || contentName !== attribute || annotated(m.typeAnnotations) ||
          attrs.some(a => a.name === "Reflect" ? Object.keys(a).some(k=>!["name","value"].includes(k)) ||
            (a.value !== undefined && !/^"[a-z][a-z0-9-]*"$/.test(a.value)) :
            a.name !== "CEReactions" || Object.keys(a).length !== 1) ||
          (m.modifiers ?? []).length) fail("Unsupported or changed IDL: " + group.interface + "." + name);
    }
  }
}

export function renderBlock(group) {
  const lines = group.members.map(entry => {
    const {name,type,attribute}=descriptor(entry);
    const helper=type==="boolean"?"Boolean":"String";
    const binding="AttributeReflection."+helper+"("+group.zigType+", "+JSON.stringify(attribute)+")";
    return '    pub const @"'+name+'" = bridge.accessor('+binding+'.get, '+binding+'.set, .{});';
  });
  // The pilot names are plain Zig identifiers. Keep the existing source
  // spelling (and reject keywords rather than emitting invalid source).
  const keywords = new Set("addrspace align allowzero and anyframe anytype asm async await break callconv catch comptime const continue defer else enum errdefer error export extern fn for if inline noalias noinline nosuspend opaque or orelse packed pub resume return linksection struct suspend switch test threadlocal try union unreachable usingnamespace var volatile while".split(" "));
  return [begin, ...lines.map((line, index) => keywords.has(descriptor(group.members[index]).name) ? line : line.replace('@"' + descriptor(group.members[index]).name + '"', descriptor(group.members[index]).name)), end].join("\n");
}

export function updateSource(source, group) {
  const start = source.indexOf(begin);
  const stop = source.indexOf(end);
  if (start < 0 || stop < start || source.lastIndexOf(begin) !== start || source.lastIndexOf(end) !== stop ||
      !source.includes("pub const JsApi = struct {\n" + begin + "\n") ||
      !source.includes('pub const name = "' + group.interface + '";') ||
      !source.includes('const AttributeReflection = @import("AttributeReflection.zig");')) fail("Invalid generated region: " + group.file);
  const outside = source.slice(0, start) + source.slice(stop + end.length);
  for (const entry of group.members) {
    const {name}=descriptor(entry);
    if (new RegExp("\\bpub\\s+const\\s+(?:" + name + '|@"' + name + '")\\s*=').test(outside)) fail("Duplicate manual binding: " + group.interface + "." + name);
  }
  return source.slice(0, start) + renderBlock(group) + source.slice(stop + end.length);
}

async function lockedInventory(policy, entry) {
  const checkout = path.resolve(root, entry.checkout);
  const git = (...args) => execFileSync("git", args, { cwd: checkout, encoding: "utf8", maxBuffer: 16 * 1024 * 1024 }).trim();
  if (path.resolve(git("rev-parse", "--show-toplevel")) !== checkout) fail("WebRef checkout missing; run npm run coverage:init");
  verifyUpstreamLock("webref", entry, { commit: git("rev-parse", "HEAD"), tree: git("rev-parse", "HEAD^{tree}"), dirty: !!git("status", "--porcelain", "--untracked-files=all") });
  return buildWebIDLInventory({ root: path.join(checkout, "ed/idl"), source: "webref", context: policy.context });
}

async function main() {
  const args = process.argv.slice(2);
  if (args.length !== 1 || !["--check", "--verify-idl", "--write"].includes(args[0])) fail("Usage: generate.mjs --check|--verify-idl|--write");
  const mode = args[0];
  const policy = validatePolicy(JSON.parse(await fs.readFile(path.join(root, "compatibility/bindings/policy.json"), "utf8")));
  const manifest = JSON.parse(await fs.readFile(path.join(root, "compatibility/upstream/manifest.json"), "utf8"));
  const entry = manifest.repositories.webref;
  if (entry.commit !== policy.webrefCommit) fail("WebRef pin changed; review binding policy before regeneration");
  if (mode !== "--check") verifyInventory(policy, await lockedInventory(policy, entry));
  const changes = [];
  for (const group of policy.groups) {
    const file = path.join(root, group.file);
    const source = await fs.readFile(file, "utf8");
    const generated = updateSource(source, group);
    if (source !== generated) changes.push({file, generated});
  }
  if (mode === "--write") {
    for (const change of changes) await fs.writeFile(change.file, change.generated);
  } else if (changes.length) {
    fail("Generated bindings are stale: " + changes.map(c => path.relative(root, c.file)).join(", ") + "; run npm run bindings:generate");
  }
  console.log("[bindings] " + policy.groups.reduce((n, g) => n + g.members.length, 0) +
    " approved declarations; " + (mode === "--check" ? "offline source drift check only" : "locked WebIDL verified") +
    "; " + changes.length + " files changed");
}

if (process.argv[1] && path.resolve(process.argv[1]) === path.resolve(fileURLToPath(import.meta.url))) {
  try { await main(); }
  catch (error) { console.error("[bindings] " + error.message); process.exitCode = 1; }
}
