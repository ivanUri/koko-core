import { mkdir, readFile, writeFile } from "node:fs/promises";
import { dirname, join, resolve } from "node:path";
import { readJson } from "../lib/io.mjs";

const GENERATED_MARKER = "// Koko generated Web API stub; status: STUB; do not hand-edit.\n";
const ZIG_KEYWORDS = new Set("addrspace align allowzero and anyframe anytype asm async await break callconv catch comptime const continue defer else enum errdefer error export extern fn for if inline noalias noinline nosuspend opaque or orelse packed pub resume return linksection struct suspend switch test threadlocal try union unreachable usingnamespace var volatile while".split(" "));

function zigIdent(value) {
  const text = String(value);
  return /^[A-Za-z_][A-Za-z0-9_]*$/.test(text) && !ZIG_KEYWORDS.has(text) ? text : `@"${text.replaceAll('"', '\\"')}"`;
}

function fileSlug(value) {
  return String(value).replace(/[^A-Za-z0-9._-]+/g, "-").replace(/^-+|-+$/g, "") || "unnamed";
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

function renderStub(definition) {
  const members = groupedMembers(definition);
  const lines = [
    GENERATED_MARKER,
    "const js = @import(\"../../js/js.zig\");",
    "const Frame = @import(\"../../browser/Frame.zig\");",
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
    "fn setNull(_: *Stub, _: js.Value) void {}",
    "fn setNullStatic(_: js.Value) void {}",
    "fn noop() void {}",
    "",
    "pub const JsApi = struct {",
    "    pub const bridge = js.Bridge(Stub);",
    "    pub const Meta = struct {",
    `        pub const name = ${JSON.stringify(definition.name)};`,
    "        pub const prototype_chain = bridge.prototypeChain();",
    "        pub var class_id: bridge.ClassId = undefined;",
    "        pub const enumerable = false;",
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
      lines.push(`    pub const ${field} = bridge.function(Stub.noop, .{ .noop = true, .length = ${minArity(member.overloads)},${member.static ? " .static = true," : ""} .js_name = ${JSON.stringify(name)} });`);
    } else if (member.kind === "attribute") {
      const getter = member.static ? "Stub.getNullStatic" : "Stub.getNull";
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
    .filter((item) => !item.source?.file?.includes("generated_stubs"))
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

export async function generateZigStubs({ inventory, actual = null, output, aggregate }) {
  const expected = typeof inventory === "string" ? await readJson(inventory) : inventory;
  const actualNames = await existingInterfaceNames(actual);
  const definitions = expected.definitions.filter((definition) =>
    ["interface", "callback-interface", "namespace"].includes(definition.kind) &&
    definition.applicable !== false && !actualNames.has(definition.name));
  const destination = resolve(output);
  await mkdir(destination, { recursive: true });
  const imports = [];
  for (const definition of definitions.sort((a, b) => a.id.localeCompare(b.id))) {
    const fileName = `${fileSlug(definition.name)}.zig`;
    const file = join(destination, fileName);
    await writeGenerated(file, renderStub(definition));
    imports.push({ definition, fileName });
  }
  if (aggregate) {
    const aggregatePath = resolve(aggregate);
    const lines = [GENERATED_MARKER, "// Generated from pinned WebRef inventory. Registration is appended after handwritten APIs.", ""];
    for (const item of imports) lines.push(`const ${fileSlug(item.definition.name)} = @import(\"generated_stubs/${item.fileName}\");`);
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
