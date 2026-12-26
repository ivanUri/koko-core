#!/usr/bin/env node
import { join, resolve } from "node:path";
import { buildWebIDLInventory } from "./webidl/inventory.mjs";
import { compareSurfaces } from "./introspection/surface.mjs";
import { buildReport, validateReport } from "./report/classify.mjs";
import { renderMarkdown } from "./report/render.mjs";
import { generateTasks } from "./tasks/generate.mjs";
import { parseArgs, readJson, required, writeJson, writeText } from "./lib/io.mjs";

function help() {
  return `Koko WebIDL compatibility framework

Commands:
  update-upstream [--only webref,wpt] [--locked]
  baseline --input <idl-root-or-webref-checkout> --output <directory> [--format webidl|webref-curated] [--context Window] [--profile full|spa-core|spa-extended]
  inventory webidl --input <idl-root> --source <name> --output <json>
  inventory webref --input <webref-checkout-or-ed> --output <json> [--context Window]
  inventory koko --root <repo-root> --output <json>
  compare --expected <json> --actual <json> --output <json>
  report --expected <json> --actual <json> --output <json> [--markdown <md>]
  surface-compare --expected <json> --actual <json> --output <json>
  tasks --report <json> --output <json>
  skeleton --expected <json> --output <directory> [--actual <json>] [--report <json>]
  zig-stubs --inventory <json> --output <directory> --aggregate-dir <directory> [--actual <json>|--root <repository>]
  structural-bindings --inventory <json> --output <directory> --report <json> [--actual <json>|--root <repository>]
  webref-descriptors --inventory <json> --manifest <json> --zig <zig> [--actual <koko-inventory.json>|--root <repository>]
  status --manifest <json> --output <json> [--actual <koko-inventory.json>|--root <repository>]
  binding-cases --interface <name> --operation <name> --output <json>
  binding-metadata --inventory <json> --output <json> [--zig <zig>]
  differential --suite <module> --output <json>
  gate --baseline <json> --current <json>
  wpt --command <runner> --test <id> [--arg <arg> ...]
  wpt-batch --command <runner> --manifest <json> --output <json> [--arg <arg> ...]

All generated files are deterministic except report generatedAt metadata.
Commands only modify explicitly requested generated outputs, never handwritten
Koko production runtime code.
`;
}

const argv = process.argv.slice(2);
const command = argv.shift();
const { options, positionals } = parseArgs(argv);
if (!command || command === "help" || options.help) { process.stdout.write(help()); process.exit(0); }

if (command === "update-upstream") {
  const { spawn } = await import("node:child_process");
  const child = spawn(process.execPath, [new URL("./upstream/update.mjs", import.meta.url).pathname, ...argv], { stdio: "inherit" });
  child.once("exit", (code) => { process.exitCode = code ?? 1; });
} else if (command === "baseline") {
  const {buildBaseline}=await import("./baseline.mjs");
  const result=await buildBaseline({root:resolve(options.root??process.cwd()),input:required(options,"input"),output:required(options,"output"),context:options.context??"Window",source:options.source??"webref",profile:options.profile??"full",format:options.format??"webidl"});
  process.stdout.write(JSON.stringify(result,null,2)+"\n");
} else if (command === "inventory") {
  const kind = positionals[0];
  const output = required(options, "output");
  if (kind === "webidl") {
    await writeJson(output, await buildWebIDLInventory({ root: required(options, "input"), source: options.source ?? "unknown", category: options.category ?? null, context: options.context ?? "Window" }));
  } else if (kind === "webref") {
    const { buildWebRefInventory } = await import("./webref/inventory.mjs");
    await writeJson(output, await buildWebRefInventory({ root: required(options, "input"), source: options.source ?? "webref", context: options.context ?? "Window" }));
  } else if (kind === "koko") {
    const { buildKokoInventory } = await import("./inventory/koko-api-inventory.mjs");
    await writeJson(output, await buildKokoInventory({ root: resolve(options.root ?? process.cwd()) }));
  } else throw new Error(`Unknown inventory kind: ${kind}`);
} else if (command === "compare" || command === "report") {
  const expected = await readJson(required(options, "expected"));
  const actual = await readJson(required(options, "actual"));
  const behavior = options.behavior ? (await readJson(options.behavior)).results ?? [] : [];
  const tests = options.tests ? (await readJson(options.tests)).results ?? [] : [];
  const report = validateReport(buildReport({ expected, actual, behavior, tests, metadata: { command, actualSource: actual.source ?? "koko" } }));
  if (command === "report") {
    report.tasks = generateTasks(report);
    await writeJson(required(options, "output"), report);
    if (options.markdown) await writeText(options.markdown, renderMarkdown(report));
  } else {
    await writeJson(required(options, "output"), { schemaVersion: 1, expected: expected.source, actual: actual.source ?? "koko", apis: report.apis, metrics: report.metrics });
  }
} else if (command === "surface-compare") {
  const expected = await readJson(required(options, "expected"));
  const actual = await readJson(required(options, "actual"));
  await writeJson(required(options, "output"), compareSurfaces(expected, actual));
} else if (command === "tasks") {
  const report = await readJson(required(options, "report"));
  await writeJson(required(options, "output"), generateTasks(report));
} else if (command === "skeleton") {
  const { generateSkeleton } = await import("./skeleton/generate.mjs");
  const result = await generateSkeleton({
    expected: await readJson(required(options, "expected")),
    actual: options.actual ? await readJson(options.actual) : null,
    report: options.report ? await readJson(options.report) : null,
    output: required(options, "output"),
  });
  process.stdout.write(`${JSON.stringify(result.manifest, null, 2)}\n`);
} else if (command === "zig-stubs") {
  const { generateZigStubs } = await import("./bindings/stubs.mjs");
  const aggregateDir = resolve(options["aggregate-dir"] ?? "src/core/webapi/generated");
  const actual = options.actual
    ? await readJson(options.actual)
    : options.root
      ? await (await import("./inventory/koko-api-inventory.mjs")).buildKokoInventory({ root: resolve(options.root) })
      : null;
  const result = await generateZigStubs({
    inventory: required(options, "inventory"),
    actual,
    output: required(options, "output"),
    aggregates: {
      page: join(aggregateDir, "page.zig"),
      dedicated_worker: join(aggregateDir, "dedicated_worker.zig"),
      shared_worker: join(aggregateDir, "shared_worker.zig"),
      service_worker: join(aggregateDir, "service_worker.zig"),
      worklet: join(aggregateDir, "worklet.zig"),
    },
  });
  process.stdout.write(`${JSON.stringify({ generated: result.generated, supplements: result.supplements, supplementedMembers: result.supplementedMembers, output: result.output, aggregate: result.aggregate, aggregates: result.aggregates }, null, 2)}\n`);
} else if (command === "structural-bindings") {
  const { generateStructuralBindings } = await import("./bindings/structural.mjs");
  const actual = options.actual
    ? await readJson(options.actual)
    : options.root
      ? await (await import("./inventory/koko-api-inventory.mjs")).buildKokoInventory({ root: resolve(options.root) })
      : null;
  const result = await generateStructuralBindings({
    inventory: required(options, "inventory"),
    actual,
    output: required(options, "output"),
    report: required(options, "report"),
  });
  process.stdout.write(`${JSON.stringify(result, null, 2)}\n`);
} else if (command === "webref-descriptors") {
  const { buildWebRefDescriptor, renderZigDescriptor } = await import("./bindings/descriptors.mjs");
  const actual = options.actual
    ? await readJson(options.actual)
    : options.root
      ? await (await import("./inventory/koko-api-inventory.mjs")).buildKokoInventory({ root: resolve(options.root) })
      : null;
  const descriptor = buildWebRefDescriptor(await readJson(required(options, "inventory")), {
    actual,
  });
  await writeJson(required(options, "manifest"), descriptor);
  await writeText(required(options, "zig"), renderZigDescriptor(descriptor));
  process.stdout.write(`${JSON.stringify({ definitions: descriptor.counts.definitions, members: descriptor.counts.members, runtimeDefinitions: descriptor.counts.runtimeDefinitions }, null, 2)}\n`);
} else if (command === "status") {
  const { buildStatusReport } = await import("./status/report.mjs");
  const manifest = await readJson(required(options, "manifest"));
  const actual = options.actual
    ? await readJson(options.actual)
    : await (await import("./inventory/koko-api-inventory.mjs")).buildKokoInventory({ root: resolve(options.root ?? process.cwd()) });
  await writeJson(required(options, "output"), buildStatusReport(manifest, actual));
} else if (command === "binding-metadata") {
  const { generateBindingMetadata, renderZigMetadata } = await import("./webidl/binding-metadata.mjs");
  const metadata = generateBindingMetadata(await readJson(required(options, "inventory")));
  await writeJson(required(options, "output"), metadata);
  if (options.zig) await writeText(options.zig, renderZigMetadata(metadata));
} else if (command === "binding-cases") {
  const { generateBindingCases } = await import("./webidl/binding-cases.mjs");
  await writeJson(required(options, "output"), { schemaVersion: 1, kind: "webidl-binding-cases", cases: generateBindingCases({ interfaceName: required(options, "interface"), operationName: required(options, "operation"), fixtureExpression: options.fixture ?? "globalThis.__compatFixture" }) });
} else if (command === "differential") {
  const { runDifferentialSuite, serializeDifferentialReport } = await import("./differential/index.mjs");
  const module = await import(new URL(resolve(required(options, "suite")), import.meta.url));
  const suite = module.default ?? module.suite ?? (typeof module.createSuite === "function" ? await module.createSuite() : null);
  if (!suite) throw new Error("Suite module must export default, suite, or createSuite()");
  const report = await runDifferentialSuite(suite);
  await writeText(required(options, "output"), serializeDifferentialReport(report));
} else if (command === "gate") {
  const { evaluateGate } = await import("./regression/gate.mjs");
  const result = evaluateGate(await readJson(required(options, "baseline")), await readJson(required(options, "current")));
  process.stdout.write(`${JSON.stringify(result, null, 2)}\n`);
  if (!result.pass) process.exitCode = 1;
} else if (command === "wpt-batch") {
  const { runWptBatch } = await import("./wpt/runner.mjs");
  const manifest = await readJson(required(options, "manifest"));
  if (!Array.isArray(manifest.ids) || manifest.ids.some(id => typeof id !== "string" || !id)) throw new Error("Expected manifest.ids");
  const args = options.arg ? [options.arg].flat().map(String) : [];
  const results = await runWptBatch({ids:manifest.ids,command:required(options,"command"),args,cwd:options.cwd,timeoutMs:Number(options.timeout ?? 120000),engine:options.engine});
  await writeJson(required(options,"output"),{schemaVersion:1,results});
  if (results.some(r=>r.status!=="PASS")) process.exitCode=1;
} else if (command === "wpt") {
  const { runWptTest } = await import("./wpt/runner.mjs");
  const args = [];
  if (options.arg) args.push(...(Array.isArray(options.arg) ? options.arg : [options.arg]));
  const result = await runWptTest({ id: required(options, "test"), command: options.command ?? "wptrunner", args, cwd: options.cwd, timeoutMs: Number(options.timeout ?? 120_000) });
  await writeJson(options.output ?? "compatibility/reports/wpt-results.json", { schemaVersion: 1, results: [result] });
  process.stdout.write(`${JSON.stringify(result, null, 2)}\n`);
  if (result.status !== "PASS") process.exitCode = 1;
} else if (command === "introspect") {
  const { spawn } = await import("node:child_process");
  const child = spawn(process.execPath, [new URL("./introspection/collect.mjs", import.meta.url).pathname, ...argv], { stdio: "inherit" });
  child.once("exit", (code) => { process.exitCode = code ?? 1; });
} else {
  throw new Error(`Unknown command: ${command}`);
}
