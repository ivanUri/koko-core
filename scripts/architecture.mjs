#!/usr/bin/env node
import { promises as fs } from "node:fs";
import path from "node:path";
import { execFileSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { scanZigImports } from "../compatibility/inventory/koko-api-inventory.mjs";
import { classifyRegistrationSources } from "../compatibility/inventory/engine-layers.mjs";

const root = fileURLToPath(new URL("../", import.meta.url));
export function layer(file) {
  if (file === "src/koko.zig") return "umbrella";
  const parts = file.split("/");
  return parts[0] === "src" ? (parts[1] === "core" ? parts.slice(1, 3).join("/") : parts[1]) : "external";
}

export function inspectImports(file, source) {
  return scanZigImports(source).map(specifier => {
    const target = specifier === "koko" ? "src/koko.zig" :
      specifier.endsWith(".zig") ? path.posix.normalize(path.posix.join(path.posix.dirname(file), specifier)) :
      "package:" + specifier;
    const from = layer(file);
    const to = layer(target);
    const internal = /^(core\/|engine$|runtime$|protocols$|support$|public$)/.test(from);
    let rule = null;
    if (internal && to === "umbrella") rule = "no-internal-umbrella";
    else if ((from.startsWith("core/") || from === "engine") && ["adapters", "protocols"].includes(to)) rule = "no-engine-to-protocol";
    else if (from === "engine" && to === "runtime") rule = "no-engine-to-runtime";
    else if (from === "core/platform" && (to.startsWith("core/") && to !== "core/platform" && target !== "src/core/profile/types.zig" ||
      ["runtime", "public"].includes(to))) rule = "platform-is-leaf";
    else if (from === "core/modules" && (to === "core/bindings" || to === "public")) rule = "no-module-to-registry";
    else if (from === "support" && (to.startsWith("core/") || ["engine", "runtime", "protocols", "adapters", "public"].includes(to))) rule = "support-is-leaf";
    return { file, target, from, to, rule };
  });
}

async function listFiles(dir) {
  const entries = await fs.readdir(path.join(root, dir), { withFileTypes: true });
  const result = [];
  for (const entry of entries) {
    const file = dir + "/" + entry.name;
    if (entry.isDirectory()) result.push(...await listFiles(file));
    else if (entry.isFile() && file.endsWith(".zig")) result.push(file);
  }
  return result.sort();
}

function git(...args) {
  return execFileSync("git", args, { cwd: root, encoding: "utf8", maxBuffer: 32 * 1024 * 1024 });
}

const key = edge => JSON.stringify([edge.file, edge.target, edge.rule]);
export function newViolations(current, previous) {
  const old = new Set(previous.filter(edge => edge.rule).map(key));
  return current.filter(edge => edge.rule && !old.has(key(edge)));
}

async function main() {
  const args = process.argv.slice(2);
  if (args.length !== 0 && (args.length !== 2 || args[0] !== "--base" || !args[1] || args[1].startsWith("-"))) {
    throw new Error("Usage: architecture.mjs [--base GIT_REF]");
  }
  const base = args[1] ? git("rev-parse", "--verify", args[1] + "^{commit}").trim() : null;
  const files = await listFiles("src");
  const edges = [];
  for (const file of files) edges.push(...inspectImports(file, await fs.readFile(path.join(root, file), "utf8")));
  const violations = edges.filter(edge => edge.rule);
  const previous = [];
  if (base) {
    const tracked = new Set(git("ls-tree", "-r", "--name-only", "-z", base, "--", "src").split("\0"));
    for (const file of new Set(violations.map(edge => edge.file))) {
      if (tracked.has(file)) previous.push(...inspectImports(file, git("show", base + ":" + file)));
    }
  }
  const regressions = base ? newViolations(violations, previous) : [];
  const layerEdges = {};
  for (const edge of edges) {
    const name = edge.from + " -> " + edge.to;
    layerEdges[name] = (layerEdges[name] || 0) + 1;
  }
  const frameConsumers = [...new Set(edges.filter(edge => edge.target === "src/core/browser/Frame.zig").map(edge => edge.file))].sort();
  const registry = "src/core/bindings/ApiRegistry.zig";
  const policy = JSON.parse(await fs.readFile(path.join(root, "compatibility/inventory/engine-layers.json"), "utf8"));
  const registration = classifyRegistrationSources(edges.filter(e => e.file === registry).map(e => e.target), policy);
  if (!registration.entries.length) throw new Error("Canonical API registry has no source imports");
  const report = { schemaVersion: 2, kind: "static-literal-import-audit", base, files: files.length,
    imports: edges.length, layerEdges, frameConsumers, violations, regressions, registration, edges };
  const output = path.join(root, "coverage-results", "architecture", "report.json");
  await fs.mkdir(path.dirname(output), { recursive: true });
  await fs.writeFile(output, JSON.stringify(report, null, 2) + "\n");
  console.log("[architecture] " + files.length + " files, " + edges.length + " literal imports, " + frameConsumers.length + " direct Frame consumers");
  console.log("[architecture] " + violations.length + " boundary violations; " + (base ? regressions.length + " new against " + base : "audit only"));
  for (const edge of regressions) console.error(edge.rule + ": " + edge.file + " -> " + edge.target);
  console.log("[architecture] " + output);
  for (const entry of registration.unresolved) console.error("registration-" + entry.status + ": " + entry.file);
  console.log("[architecture] " + registration.entries.length + " distinct registration sources; " + registration.unresolved.length + " unresolved ownership");
  if (regressions.length || registration.unresolved.length) process.exitCode = 1;
}

if (process.argv[1] && path.resolve(process.argv[1]) === path.resolve(fileURLToPath(import.meta.url))) {
  try { await main(); }
  catch (error) { console.error(error.message); process.exitCode = 2; }
}
