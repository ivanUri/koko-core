import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import path from "node:path";
import test from "node:test";

const projectRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "../..");
const suite = path.join(projectRoot, "bench", "suites", "direct-core.mjs");

test("direct-core exposes a reproducible async completion policy", () => {
  const result = spawnSync(process.execPath, [suite, "--help"], {
    cwd: projectRoot,
    encoding: "utf8",
  });
  assert.equal(result.status, 0, result.stderr);
  assert.match(result.stdout, /--settle-ms N/);
  assert.match(result.stdout, /--nodes N/);
});

test("shadow fixture keeps a conditional geometry assertion and honest async metadata", () => {
  const source = readFileSync(suite, "utf8");
  assert.match(source, /shadow: page\(script\(/);
  assert.match(source, /getBoundingClientRect\(\)\.width===37/);
  assert.match(source, /if\(r\.querySelector\('span'\)\.getBoundingClientRect\(\)\.width===37\)\{\"\+marker\+\"\}/);
  const workloads = source.match(/const asyncWorkloads = new Set\(\[(.*?)\]\)/)?.[1];
  assert.ok(workloads, "explicit async workload set");
  const names = JSON.parse("[" + workloads + "]");
  for (const name of ["iframe", "worker", "messaging", "wasm", "observer"]) assert.ok(names.includes(name));
  assert.ok(!names.includes("shadow"));
  assert.match(source, /settleMs: options\.settleMs/);
});

test("correctness-marker failures retain returned HTML evidence", () => {
  const source = readFileSync(suite, "utf8");
  assert.match(source, /partialHtml: html,\s*failureKind: "correctness-marker"/);
  assert.match(source, /details\.failureKind = value\.failureKind/);
});
