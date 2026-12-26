import { mkdir, readFile, readdir, rmdir, unlink, writeFile } from "node:fs/promises";
import { basename, dirname, join, relative, resolve, sep } from "node:path";
import { readJson } from "../lib/io.mjs";

const GENERATED_MARKER = "// Koko generated Web API stub; status: STUB; do not hand-edit.\n";
const ZIG_KEYWORDS = new Set("addrspace align allowzero and anyframe anytype asm async await break callconv catch comptime const continue defer else enum errdefer error export extern fn for if inline noalias noinline nosuspend opaque or orelse packed pub resume return linksection struct suspend switch test threadlocal try union unreachable usingnamespace var volatile while".split(" "));

// V8 installs this namespace while creating a context. Keep the WebRef
// declaration in the type registry, but do not put a second property on the
// global object before V8 installs its native implementation.
const NATIVE_GLOBAL_NAMES = new Set(["WebAssembly"]);

function zigIdent(value) {
  const text = String(value);
  return /^[A-Za-z_][A-Za-z0-9_]*$/.test(text) && !ZIG_KEYWORDS.has(text) ? text : `@"${text.replaceAll('"', '\\"')}"`;
}

function fileSlug(value) {
  return String(value).replace(/[^A-Za-z0-9._-]+/g, "-").replace(/^-+|-+$/g, "") || "unnamed";
}

function sourceFolder(definition) {
  const sourceFile = definition.source?.file ?? "other.idl";
  const sourceName = basename(sourceFile).replace(/\.[^.]+$/, "");
  return fileSlug(sourceName.toLowerCase());
}

function mergeDefinitions(definitions) {
  const byName = new Map();
  for (const definition of definitions) {
    const existing = byName.get(definition.name);
    if (!existing) {
      byName.set(definition.name, { ...definition, members: [...(definition.members ?? [])] });
      continue;
    }
    existing.members.push(...(definition.members ?? []));
  }
  return [...byName.values()];
}

function minArity(members) {
  const values = members.map((member) => (member.arguments ?? []).filter((argument) => !argument.optional && !argument.variadic).length);
  return values.length ? Math.min(...values) : 0;
}

function groupedMembers(definition) {
  const groups = new Map();
  for (const member of definition.members ?? []) {
    if (!["operation", "attribute", "constant", "constructor"].includes(member.kind)) continue;
    const key = JSON.stringify([member.kind, member.name ?? member.kind, Boolean(member.static)]);
    const group = groups.get(key) ?? { ...member, overloads: [] };
    group.overloads.push(member);
    groups.set(key, group);
  }
  return [...groups.values()].sort((a, b) => `${a.kind}/${a.name}`.localeCompare(`${b.kind}/${b.name}`));
}

function options(staticMember, name) {
  const values = [];
  if (staticMember) values.push(".static = true");
  values.push(`.js_name = ${JSON.stringify(name)}`);
  return `.{ ${values.join(", ")} }`;
}

function webidlType(member) {
  return String(member.returnType ?? member.type ?? "").replace(/\s+/g, "");
}

function returnShape(member) {
  const type = webidlType(member);
  if (/^Promise(?:<|$)/.test(type)) return "promise";
  if (type === "undefined" || type === "void" || type === "") return "void";
  if (type === "boolean") return "boolean";
  if (/^(?:DOMString|USVString|ByteString)$/.test(type)) return "string";
  if (/^(?:unrestricted)?(?:double|float|long|short|byte|bigint|unsigned)/.test(type)) return "number";
  return "value";
}

function operationHandler(member, staticMember) {
  const suffix = staticMember ? "Static" : "";
  switch (returnShape(member)) {
    case "promise": return `Stub.resolvePromise${suffix}`;
    case "boolean": return `Stub.returnFalse${suffix}`;
    case "number": return `Stub.returnZero${suffix}`;
    case "string": return `Stub.returnEmptyString${suffix}`;
    case "value": return `Stub.returnUndefined${suffix}`;
    default: return `Stub.noop${suffix}`;
  }
}

function accessorHandler(member, staticMember) {
  const suffix = staticMember ? "Static" : "";
  switch (returnShape(member)) {
    case "boolean": return `Stub.getFalse${suffix}`;
    case "number": return `Stub.getZero${suffix}`;
    case "string": return `Stub.getEmptyString${suffix}`;
    case "promise": return `Stub.getPromise${suffix}`;
    default: return `Stub.getNull${suffix}`;
  }
}

function renderStub(definition, relativePrefix) {
  const members = groupedMembers(definition);
  const lines = [
    GENERATED_MARKER,
    `const js = @import(\"${relativePrefix}js/js.zig\");`,
    `const Frame = @import(\"${relativePrefix}browser/Frame.zig\");`,
    "",
    "const Stub = @This();",
    "",
    "_frame: *Frame,",
    "",
    "pub fn init(frame: *Frame) !*Stub {",
    "    return frame._factory.create(Stub{ ._frame = frame });",
    "}",
    "",
    "fn getNull(_: *const Stub) ?bool { return null; }",
    "fn getNullStatic() ?bool { return null; }",
    "fn getFalse(_: *const Stub) bool { return false; }",
    "fn getFalseStatic() bool { return false; }",
    "fn getZero(_: *const Stub) f64 { return 0; }",
    "fn getZeroStatic() f64 { return 0; }",
    "fn getEmptyString(_: *const Stub) []const u8 { return \"\"; }",
    "fn getEmptyStringStatic() []const u8 { return \"\"; }",
    "fn getPromise(_: *const Stub, frame: *Frame) !js.Promise { return frame.js.local.?.resolvePromise(.{}); }",
    "fn getPromiseStatic(frame: *Frame) !js.Promise { return frame.js.local.?.resolvePromise(.{}); }",
    "fn setNull(_: *Stub, _: js.Value) void {}",
    "fn setNullStatic(_: js.Value) void {}",
    "fn noop(_: *const Stub) void {}",
    "fn noopStatic() void {}",
    "fn returnFalse(_: *const Stub) bool { return false; }",
    "fn returnFalseStatic() bool { return false; }",
    "fn returnZero(_: *const Stub) f64 { return 0; }",
    "fn returnZeroStatic() f64 { return 0; }",
    "fn returnEmptyString(_: *const Stub) []const u8 { return \"\"; }",
    "fn returnEmptyStringStatic() []const u8 { return \"\"; }",
    "fn resolvePromise(_: *const Stub, frame: *Frame) !js.Promise { return frame.js.local.?.resolvePromise(.{}); }",
    "fn resolvePromiseStatic(frame: *Frame) !js.Promise { return frame.js.local.?.resolvePromise(.{}); }",
    "fn returnUndefined(_: *const Stub, frame: *Frame) !js.Value { const local = frame.js.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }",
    "fn returnUndefinedStatic(frame: *Frame) !js.Value { const local = frame.js.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }",
    "",
    "pub const JsApi = struct {",
    "    pub const bridge = js.Bridge(Stub);",
    "    pub const Meta = struct {",
    `        pub const name = ${JSON.stringify(definition.name)};`,
    "        pub const prototype_chain = bridge.prototypeChain();",
    "        pub var class_id: bridge.ClassId = undefined;",
    "        pub const enumerable = false;",
    ...(NATIVE_GLOBAL_NAMES.has(definition.name) ? ["        pub const skip_global = true;"] : []),
    "    };",
  ];
  if (["interface", "callback-interface"].includes(definition.kind)) {
    lines.push(`    pub const constructor = bridge.constructor(Stub.init, .{ .length = ${minArity(members.filter((member) => member.kind === "constructor"))} });`);
  }
  let index = 0;
  for (const member of members) {
    const field = `member_${index++}`;
    const name = member.name ?? member.kind;
    if (member.kind === "constructor") continue;
    if (member.kind === "operation") {
      lines.push(`    pub const ${field} = bridge.function(${operationHandler(member, Boolean(member.static))}, .{ .length = ${minArity(member.overloads)},${member.static ? " .static = true," : ""} .js_name = ${JSON.stringify(name)} });`);
    } else if (member.kind === "attribute") {
      const getter = accessorHandler(member, Boolean(member.static));
      const setter = member.readonly ? "null" : member.static ? "Stub.setNullStatic" : "Stub.setNull";
      lines.push(`    pub const ${field} = bridge.accessor(${getter}, ${setter}, ${options(Boolean(member.static), name)});`);
    } else if (member.kind === "constant") {
      lines.push(`    pub const ${zigIdent(name)} = bridge.property(null, .{ .template = true });`);
    }
  }
  lines.push("};", "");
  return lines.join("\n");
}

async function existingInterfaceNames(actualPath) {
  if (!actualPath) return new Set();
  const actual = await readJson(actualPath);
  return new Set((actual.interfaces ?? [])
    .filter((item) => {
      const file = item.source?.file ?? "";
      return !file.includes("generated_stubs") && !file.includes("/modules/webref/");
    })
    .map((item) => item.name));
}

async function writeGenerated(file, source) {
  try {
    const existing = await readFile(file, "utf8");
    if (!existing.startsWith(GENERATED_MARKER)) throw new Error(`Refusing to overwrite handwritten file: ${file}`);
  } catch (error) {
    if (error.code !== "ENOENT") throw error;
  }
  await mkdir(dirname(file), { recursive: true });
  await writeFile(file, source, "utf8");
}

async function removeStaleGenerated(directory, keep) {
  let entries;
  try {
    entries = await readdir(directory, { withFileTypes: true });
  } catch (error) {
    if (error.code === "ENOENT") return;
    throw error;
  }
  for (const entry of entries) {
    const file = join(directory, entry.name);
    if (entry.isDirectory()) {
      await removeStaleGenerated(file, keep);
      try {
        if ((await readdir(file)).length === 0) await rmdir(file);
      } catch (error) {
        if (error.code !== "ENOENT" && error.code !== "ENOTEMPTY") throw error;
      }
      continue;
    }
    if (!entry.isFile() || !entry.name.endsWith(".zig") || keep.has(file)) continue;
    const source = await readFile(file, "utf8");
    if (source.startsWith(GENERATED_MARKER)) await unlink(file);
  }
}

export async function generateZigStubs({ inventory, actual = null, output, aggregate }) {
  const expected = typeof inventory === "string" ? await readJson(inventory) : inventory;
  const actualNames = await existingInterfaceNames(actual);
  const definitions = mergeDefinitions(expected.definitions.filter((definition) =>
    ["interface", "callback-interface", "namespace"].includes(definition.kind) &&
    definition.applicable !== false && !actualNames.has(definition.name)
  ));
  const destination = resolve(output);
  await mkdir(destination, { recursive: true });
  const imports = [];
  for (const definition of definitions.sort((a, b) => a.id.localeCompare(b.id))) {
    const fileName = `${sourceFolder(definition)}/${fileSlug(definition.name)}.zig`;
    const file = join(destination, fileName);
    const relativePrefix = "../".repeat(fileName.split("/").length + 1);
    await writeGenerated(file, renderStub(definition, relativePrefix));
    imports.push({ definition, fileName });
  }
  await removeStaleGenerated(destination, new Set(imports.map((item) => join(destination, item.fileName))));
  if (aggregate) {
    const aggregatePath = resolve(aggregate);
    const lines = [
      GENERATED_MARKER,
      "// Generated from pinned WebRef inventory. Registration is appended after handwritten APIs.",
      `// Scope: ${definitions.length} applicable interface-like definitions; WebRef inventory has ${expected.definitions.length} total definitions.`,
      "// Files are grouped by their source IDL filename; this is a runtime surface stub, not semantic WebIDL implementation.",
      "",
    ];
    for (const item of imports) {
      let importPath = relative(dirname(aggregatePath), join(destination, item.fileName)).split(sep).join("/");
      lines.push(`const ${fileSlug(item.definition.name)} = @import(\"${importPath}\");`);
    }
    lines.push("", "pub fn registerTypes() []const type {", "    return &.{");
    for (const item of imports) lines.push(`        ${fileSlug(item.definition.name)},`);
    lines.push("    };", "}", "");
    await writeGenerated(aggregatePath, lines.join("\n"));
  }
  return { generated: imports.length, output: destination, aggregate: aggregate ? resolve(aggregate) : null, names: imports.map((item) => item.definition.name) };
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const result = await generateZigStubs({ inventory: process.argv[2], actual: process.argv[3], output: process.argv[4], aggregate: process.argv[5] });
  process.stdout.write(`${JSON.stringify(result, null, 2)}\n`);
}
