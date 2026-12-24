import { readdir } from "node:fs/promises";
import { join, relative, resolve } from "node:path";
import { parseWebIDLFile } from "./parser.mjs";
import { createHash } from "node:crypto";
import { readFile } from "node:fs/promises";
import { stableId } from "../lib/model.mjs";
import { resolveDefinitions } from "./resolver.mjs";

async function idlFiles(root) {
  const result = [];
  async function walk(directory) {
    for (const entry of await readdir(directory, { withFileTypes: true })) {
      if (entry.name.startsWith(".")) continue;
      const path = join(directory, entry.name);
      if (entry.isDirectory()) await walk(path);
      else if (entry.isFile() && path.endsWith(".idl")) result.push(path);
    }
  }
  await walk(root);
  return result.sort();
}

function categoryFor(file, override) {
  if (override) return override;
  const value = file.toLowerCase();
  if (value.includes("dom")) return "DOM";
  if (value.includes("fetch")) return "FETCH";
  if (value.includes("stream")) return "STREAMS";
  if (value.includes("css")) return "CSSOM";
  if (value.includes("worker")) return "WORKERS";
  if (value.includes("event")) return "EVENTS";
  if (value.includes("canvas")) return "CANVAS";
  if (value.includes("audio")) return "WEB_AUDIO";
  if (value.includes("rtc")) return "WEBRTC";
  return "OTHER";
}

export async function buildWebIDLInventory({ root, source = "unknown", category = null, context = "Window", parseFile = parseWebIDLFile, exclude = [] }) {
  const absoluteRoot = resolve(root);
  const files = (await idlFiles(absoluteRoot)).filter((file) => !exclude.includes(relative(absoluteRoot, file)));
  const parsed = await Promise.all(files.map((file) => parseFile(file, absoluteRoot)));
  const definitions = parsed.flatMap((file) => file.definitions.map((definition) => ({
    ...definition,
    id: stableId([source, definition.kind, definition.name]),
    category: categoryFor(file.file, category),
    context,
    source: { ...definition.source, file: relative(absoluteRoot, join(absoluteRoot, definition.source.file)) },
  })));
  const includes = parsed.flatMap((file) => file.includes.map((include) => ({ ...include, source: { ...include.source, file: file.file } })));
  if (!files.length) throw new Error("No .idl files found at " + absoluteRoot);
  const hash=createHash("sha256");
  for (const file of files) {
    hash.update(relative(absoluteRoot,file).split("\\").join("/")+"\0");
    hash.update(await readFile(file));
    hash.update("\0");
  }
  const resolved=resolveDefinitions({definitions,includes,source,context});
  return {
    schemaVersion: 5,
    kind: "webidl-inventory",
    source,
    context,
    root: relative(process.cwd(), absoluteRoot),
    contentHash: "sha256:"+hash.digest("hex"),
    files: parsed.map((file) => file.file).sort(),
    ...resolved,
    includes: includes.sort((a, b) => `${a.target}/${a.mixin}`.localeCompare(`${b.target}/${b.mixin}`)),
  };
}
