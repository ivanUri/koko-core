import { mkdir, readFile } from "node:fs/promises";
import { join, resolve } from "node:path";
import { stableId, stableJson } from "../lib/model.mjs";
import { readJson, writeJson } from "../lib/io.mjs";

const GENERATED_BY = "koko-webref-skeleton-v1";

function slug(value) {
  return String(value).replace(/[^A-Za-z0-9._-]+/g, "-").replace(/^-+|-+$/g, "") || "unnamed";
}

function memberSignature(member) {
  return JSON.stringify({
    kind: member.kind, name: member.name ?? null, static: Boolean(member.static),
    type: member.type ?? null, returnType: member.returnType ?? null,
    readonly: Boolean(member.readonly), required: Boolean(member.required),
    special: member.special ?? null, modifiers: member.modifiers ?? [],
    arguments: (member.arguments ?? []).map((argument) => ({
      name: argument.name ?? null, type: argument.type ?? null,
      optional: Boolean(argument.optional), variadic: Boolean(argument.variadic), default: argument.default ?? null,
    })),
  });
}

function definitionState(definition) {
  return {
    key: stableId([definition.kind, definition.name]),
    kind: definition.kind,
    name: definition.name,
    inheritance: definition.inherited ?? null,
    exposure: definition.exposure ?? null,
    members: (definition.members ?? []).map((member) => ({
      key: stableId([member.kind, member.name ?? "anonymous", member.static ? "static" : "instance", memberSignature(member)]),
      signature: memberSignature(member),
    })).sort((a, b) => a.key.localeCompare(b.key)),
  };
}

function diffMaps(previous, current) {
  const before = new Map((previous ?? []).map((item) => [item.key, item]));
  const after = new Map((current ?? []).map((item) => [item.key, item]));
  const added = [...after.keys()].filter((key) => !before.has(key)).sort();
  const removed = [...before.keys()].filter((key) => !after.has(key)).sort();
  const changed = [];
  for (const key of [...after.keys()].filter((item) => before.has(item)).sort()) {
    const old = before.get(key), next = after.get(key);
    const changes = [];
    if (old.inheritance !== next.inheritance) changes.push("inheritance");
    if (JSON.stringify(old.exposure) !== JSON.stringify(next.exposure)) changes.push("exposure");
    if (JSON.stringify(old.members) !== JSON.stringify(next.members)) changes.push("signature");
    if (changes.length) changed.push({ key, changes });
  }
  return { added, removed, changed };
}

function reportFor(report, id) {
  return report?.apis?.find((api) => api.id === id) ?? null;
}

function implementationState(api) {
  return {
    sourceImplementation: api?.evidence?.actual ?? null,
    bindingRegistration: api?.binding ?? "UNKNOWN",
    runtimeExposure: api?.presence ?? null,
    behavior: api?.behavior ?? "UNKNOWN",
    testCoverage: api?.coverage ?? "UNKNOWN",
    status: api?.status ?? "UNKNOWN",
    owner: api?.evidence?.bindingSource ?? null,
  };
}

async function readOptionalJson(file) {
  try { return await readJson(file); } catch (error) {
    if (error.code === "ENOENT") return null;
    throw error;
  }
}

async function writeGenerated(file, value) {
  const existing = await readOptionalJson(file);
  if (existing && existing.generatedBy !== GENERATED_BY) {
    throw new Error(`Refusing to overwrite non-generated skeleton file: ${file}`);
  }
  await writeJson(file, value);
}

export async function generateSkeleton({ expected, actual = null, report = null, output }) {
  const destination = resolve(output);
  await mkdir(destination, { recursive: true });
  const reportById = new Map((report?.apis ?? []).map((api) => [api.id, api]));
  const definitions = expected.definitions.map((definition) => {
    const definitionApi = reportFor(report, definition.id);
    const members = (definition.members ?? []).map((member) => ({
      id: member.id,
      kind: member.kind,
      name: member.name ?? member.kind,
      source: member.source,
      signature: memberSignature(member),
      state: implementationState(reportById.get(member.id)),
    })).sort((a, b) => a.id.localeCompare(b.id));
    return {
      id: definition.id,
      kind: definition.kind,
      name: definition.name,
      specification: definition.source?.spec ?? null,
      source: definition.source,
      inheritance: definition.inherited ?? null,
      exposure: definition.exposure ?? null,
      state: implementationState(definitionApi),
      members,
      generatedBy: GENERATED_BY,
    };
  }).sort((a, b) => a.id.localeCompare(b.id));
  const states = expected.definitions.map(definitionState).sort((a, b) => a.key.localeCompare(b.key));
  const previous = await readOptionalJson(join(destination, "inventory-state.json"));
  const diff = {
    schemaVersion: 1,
    generatedBy: GENERATED_BY,
    previousContentHash: previous?.contentHash ?? null,
    currentContentHash: expected.contentHash ?? null,
    definitions: diffMaps(previous?.definitions, states),
    duplicates: (expected.diagnostics ?? []).filter((diagnostic) => diagnostic.kind.includes("duplicate")),
  };
  const specifications = new Map();
  for (const definition of definitions) {
    const key = definition.specification ?? "unspecified";
    const group = specifications.get(key) ?? { key, definitions: [] };
    group.definitions.push(definition);
    specifications.set(key, group);
  }
  const files = [];
  for (const group of [...specifications.values()].sort((a, b) => a.key.localeCompare(b.key))) {
    const specDir = join(destination, "specifications", slug(group.key));
    for (const definition of group.definitions) {
      const file = join(specDir, "interfaces", `${slug(definition.kind)}-${slug(definition.name)}.json`);
      await writeGenerated(file, definition);
      files.push(file.slice(destination.length + 1).split("\\").join("/"));
    }
  }
  await writeGenerated(join(destination, "inventory-state.json"), {
    schemaVersion: 1, generatedBy: GENERATED_BY, contentHash: expected.contentHash ?? null, definitions: states,
  });
  await writeGenerated(join(destination, "diff.json"), diff);
  const manifest = {
    schemaVersion: 1,
    generatedBy: GENERATED_BY,
    source: expected.source,
    context: expected.context,
    contentHash: expected.contentHash ?? null,
    counts: {
      definitions: expected.definitions.length,
      members: expected.members.length,
      specifications: specifications.size,
      diagnostics: expected.diagnostics?.length ?? 0,
      ...(report?.metrics?.api ? { report: report.metrics.api } : {}),
    },
    files: files.sort(),
    diff: {
      addedDefinitions: diff.definitions.added.length,
      removedDefinitions: diff.definitions.removed.length,
      changedDefinitions: diff.definitions.changed.length,
      duplicateDiagnostics: diff.duplicates.length,
    },
  };
  await writeGenerated(join(destination, "manifest.json"), manifest);
  return { output: destination, manifest, diff };
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const expected = await readJson(process.argv[2]);
  const actual = process.argv[3] ? await readOptionalJson(process.argv[3]) : null;
  const report = process.argv[4] ? await readOptionalJson(process.argv[4]) : null;
  const result = await generateSkeleton({ expected, actual, report, output: process.argv[5] });
  process.stdout.write(`${stableJson(result.manifest)}`);
}
