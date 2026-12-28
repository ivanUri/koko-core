import { mkdir, readFile, readdir, rmdir, unlink, writeFile } from "node:fs/promises";
import { basename, dirname, join, relative, resolve, sep } from "node:path";
import { readJson } from "../lib/io.mjs";
import { renderMember } from "./structural.mjs";

const GENERATED_MARKER = "// Koko generated Web API stub; status: STUB; do not hand-edit.\n";
const GENERATED_PREFIX = "// Koko generated Web API stub; status: STUB; do not hand-edit.";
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

function exposureContexts(definition) {
  return Array.isArray(definition.exposure?.contexts) ? definition.exposure.contexts : [];
}

function contextMatches(definition, context) {
  const contexts = exposureContexts(definition);
  if (contexts.length === 0 || contexts.includes("*")) return true;
  if (context === "page") return contexts.includes("Window");
  if (context === "dedicated_worker") return contexts.includes("DedicatedWorker") || contexts.includes("Worker");
  if (context === "shared_worker") return contexts.includes("SharedWorker") || contexts.includes("Worker");
  if (context === "service_worker") return contexts.includes("ServiceWorker") || contexts.includes("Worker");
  if (context === "worklet") return contexts.some((item) => item.endsWith("Worklet") || item === "Worklet");
  return contexts.includes(context);
}

function interfaceNames(record) {
  // `name` is the public bridge identity parsed from JsApi.Meta. Internal
  // qualified names and owner types are implementation details: using them
  // as WebIDL identities can suppress an unrelated generated definition
  // (for example a Zig `Font` owner implementing HTMLFontElement).
  const casingAlias = typeof record.name === "string" &&
    typeof record.qualifiedName === "string" &&
    record.name.toLowerCase() === record.qualifiedName.toLowerCase()
    ? record.qualifiedName
    : null;
  return [record.name, record.meta?.webidl_name, casingAlias]
    .filter((name) => typeof name === "string" && name.length > 0);
}

function materializeMembers(inventory, definition) {
  if (Array.isArray(definition.members)) return definition.members;
  if (!Array.isArray(inventory.members)) return [];
  const start = Number.isInteger(definition.memberStart) ? definition.memberStart : 0;
  const count = Number.isInteger(definition.memberCount) ? definition.memberCount : 0;
  return inventory.members.slice(start, start + count);
}

function materializeDefinitions(inventory) {
  return (inventory.definitions ?? []).map((definition) => ({
    ...definition,
    members: materializeMembers(inventory, definition),
  }));
}

// Reconciliation identity is deliberately stronger than a display name. A
// handwritten member can satisfy a WebIDL declaration only when its complete
// declaration identity is available; otherwise a non-runtime supplement is
// emitted for review instead of silently dropping the declaration.
function memberSignature(member) {
  return JSON.stringify({
    kind: member.kind ?? null,
    name: member.name ?? null,
    static: Boolean(member.static),
    special: (member.modifiers ?? []).filter((modifier) => ["getter", "setter", "deleter", "legacycaller", "stringifier"].includes(modifier)).sort(),
    type: member.type ?? member.returnType ?? null,
    returnType: member.returnType ?? null,
    arguments: (member.arguments ?? []).map((argument) => ({
      type: argument.type ?? null,
      optional: Boolean(argument.optional),
      variadic: Boolean(argument.variadic),
      default: argument.default ?? null,
      extendedAttributes: argument.extendedAttributes ?? [],
    })),
  });
}

function actualMemberMatches(expected, actual) {
  const signature = actual?.webidlSignature ?? actual?.signature;
  return signature && (signature === memberSignature(expected) || JSON.stringify(signature) === memberSignature(expected));
}

function sameMemberIdentity(expected, actual) {
  if (expected.kind === "special-operation") {
    const targetIndex = { getter: 0, setter: 1, deleter: 2 }[expected.special ?? expected.name];
    const factory = actual.binding?.factory;
    const targets = actual.binding?.targets ?? [];
    const target = factory === "bridge.indexedWithSetterDeleter"
      ? targets[{ 0: 0, 1: 2, 2: 3 }[targetIndex]]
      : factory === "bridge.namedIndexed"
        ? targets[targetIndex]
        : factory === "bridge.indexed"
          ? targetIndex === 0 ? targets[0] : null
          : null;
    return ["indexed", "indexedWithSetterDeleter", "namedIndexed"].includes(actual.kind) &&
      target != null && target !== "null";
  }
  return expected.kind === actual.kind &&
    (expected.name ?? expected.kind) === (actual.name ?? actual.declaredName ?? actual.kind) &&
    Boolean(expected.static) === Boolean(actual.static ?? actual.binding?.static);
}

function renderSupplement(definition, owner, missing, unverified, definitions, relativePrefix) {
  const lines = [
    GENERATED_MARKER,
    "// Structural member supplement; it is not a second runtime owner and is not registered globally.",
    `// Owner: ${owner}`,
    `const structural = @import(\"${relativePrefix}types/Structural.zig\");`,
    "",
    `pub const interface_name = ${JSON.stringify(definition.name)};`,
    `pub const definition_id = ${JSON.stringify(definition.id)};`,
    `pub const owner = ${JSON.stringify(owner)};`,
    "pub const missing_members = &.{",
  ];
  for (const member of missing) {
    lines.push(`    ${renderMember(member, definitions, "typed")},`);
  }
  lines.push("};", "", "pub const unverified_members = &.{");
  for (const member of unverified) lines.push(`    ${renderMember(member, definitions, "typed")},`);
  lines.push("};", "");
  return lines.join("\n");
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
    if (!["operation", "special-operation", "attribute", "constant", "constructor", "iterable", "async-iterable", "maplike", "setlike", "callable", "stringifier"].includes(member.kind)) continue;
    // WebIDL special operations named item()/namedItem()/getItem() still
    // expose callable methods. Only the anonymous getter/setter/deleter
    // forms are property-interceptor declarations.
    const kind = member.kind === "special-operation" && !["getter", "setter", "deleter"].includes(member.name)
      ? "operation"
      : member.kind;
    const key = JSON.stringify([kind, member.name ?? member.kind, Boolean(member.static)]);
    const group = groups.get(key) ?? { ...member, overloads: [] };
    group.overloads.push(member);
    groups.set(key, group);
  }
  return [...groups.values()].sort((a, b) => `${a.kind}/${a.name}`.localeCompare(`${b.kind}/${b.name}`));
}

function specialOperations(definition, name) {
  return (definition.members ?? []).filter((member) =>
    member.kind === "special-operation" && member.name === name && member.static !== true,
  );
}

function argumentType(argument) {
  return String(argument?.type ?? "").replace(/\s+/g, "");
}

function indexedSpecialOperation(definition, name) {
  return specialOperations(definition, name).find((member) =>
    argumentType(member.arguments?.[0]).startsWith("unsigned") ||
    /^(?:long|short|byte|octet|double|float|unrestricted)/.test(argumentType(member.arguments?.[0])),
  );
}

function namedSpecialOperation(definition, name) {
  return specialOperations(definition, name).find((member) =>
    /^(?:DOMString|USVString|ByteString|CSSOMString)$/.test(argumentType(member.arguments?.[0])),
  );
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
  // WebIDL nullable primitives retain their primitive conversion shape. The
  // previous exact-match checks sent DOMString?, boolean?, and numeric?
  // members through the object fallback, which exposed undefined at runtime.
  const type = webidlType(member).replace(/\?$/, "");
  if (/^Promise(?:<|$)/.test(type)) return "promise";
  if (type === "undefined" || type === "void" || type === "") return "void";
  if (type === "boolean") return "boolean";
  if (/^(?:DOMString|USVString|ByteString|CSSOMString)$/.test(type)) return "string";
  if (/^(?:unrestricted)?(?:double|float|long|short|byte|bigint|unsigned)/.test(type)) return "number";
  if (/^(?:sequence|FrozenArray|ObservableArray)</.test(type)) return "sequence";
  if (type === "object" || type === "any" || /^record</.test(type)) return "object";
  return "value";
}

function operationHandler(member, staticMember) {
  const suffix = staticMember ? "Static" : "";
  switch (returnShape(member)) {
    case "promise": return `Stub.resolvePromise${suffix}`;
    case "boolean": return `Stub.returnFalse${suffix}`;
    case "number": return `Stub.returnZero${suffix}`;
    case "string": return `Stub.returnEmptyString${suffix}`;
    case "sequence": return `Stub.returnSequence${suffix}`;
    case "object": return `Stub.returnObject${suffix}`;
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
    case "sequence": return `Stub.getSequence${suffix}`;
    case "object": return `Stub.getObject${suffix}`;
    default: return `Stub.getNull${suffix}`;
  }
}

function collectionMethods(kind) {
  if (kind === "maplike") return ["get", "has", "delete", "clear", "entries", "keys", "values", "forEach"];
  if (kind === "setlike") return ["add", "has", "delete", "clear", "entries", "keys", "values", "forEach"];
  return [];
}

function renderStub(definition, relativePrefix) {
  const members = groupedMembers(definition);
  const lines = [
    GENERATED_MARKER,
    `const js = @import(\"${relativePrefix}js/js.zig\");`,
    `const Execution = js.Execution;`,
    "",
    "const Stub = @This();",
    "",
    "_exec: *const Execution,",
    "",
    "pub fn init(exec: *const Execution) !*Stub {",
    "    return exec._factory.create(Stub{ ._exec = exec });",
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
    "fn getObject(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }",
    "fn getObjectStatic(exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }",
    "fn getSequence(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.newArray(0).toValue(); }",
    "fn getSequenceStatic(exec: *const Execution) !js.Value { return exec.context.local.?.newArray(0).toValue(); }",
    "fn indexedGet(_: *const Stub, _: u32, exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }",
    "fn indexedSet(_: *Stub, _: u32, _: js.Value, _: *const Execution) bool { return false; }",
    "fn indexedDelete(_: *Stub, _: u32, _: *const Execution) !bool { return false; }",
    "fn namedGet(_: *const Stub, _: []const u8, exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }",
    "fn namedSet(_: *Stub, _: []const u8, _: js.Value, _: *const Execution) bool { return false; }",
    "fn namedDelete(_: *Stub, _: []const u8, _: *const Execution) !bool { return false; }",
    "fn getCollectionSize(_: *const Stub) u32 { return 0; }",
    "fn emptyCollectionIterator(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.exec(\"({ next() { return { done: true, value: undefined }; }, [Symbol.iterator]() { return this; } })\", \"generated-empty-collection-iterator\"); }",
    "fn emptyCollectionIteratorStatic(exec: *const Execution) !js.Value { return exec.context.local.?.exec(\"({ next() { return { done: true, value: undefined }; }, [Symbol.iterator]() { return this; } })\", \"generated-empty-collection-iterator-static\"); }",
    "fn collectionHas(_: *const Stub, _: js.Value) bool { return false; }",
    "fn collectionDelete(_: *const Stub, _: js.Value) bool { return false; }",
    "fn collectionClear(_: *const Stub) void {}",
    "fn collectionForEach(_: *const Stub, _: js.Value, _: js.Value) void {}",
    "fn collectionGet(_: *const Stub, _: js.Value, exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }",
    "fn collectionAdd(_: *const Stub, _: js.Value, exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }",
    "fn collectionSet(_: *const Stub, _: js.Value, _: js.Value, exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }",
    "fn getPromise(_: *const Stub, exec: *const Execution) !js.Promise { return exec.context.local.?.resolvePromise(.{}); }",
    "fn getPromiseStatic(exec: *const Execution) !js.Promise { return exec.context.local.?.resolvePromise(.{}); }",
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
    "fn returnObject(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }",
    "fn returnObjectStatic(exec: *const Execution) !js.Value { return exec.context.local.?.newObject().toValue(); }",
    "fn returnSequence(_: *const Stub, exec: *const Execution) !js.Value { return exec.context.local.?.newArray(0).toValue(); }",
    "fn returnSequenceStatic(exec: *const Execution) !js.Value { return exec.context.local.?.newArray(0).toValue(); }",
    "fn resolvePromise(_: *const Stub, exec: *const Execution) !js.Promise { return exec.context.local.?.resolvePromise(.{}); }",
    "fn resolvePromiseStatic(exec: *const Execution) !js.Promise { return exec.context.local.?.resolvePromise(.{}); }",
    "fn returnUndefined(_: *const Stub, exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }",
    "fn returnUndefinedStatic(exec: *const Execution) !js.Value { const local = exec.context.local.?; return .{ .local = local, .handle = local.isolate.initUndefined() }; }",
    "",
    "pub const JsApi = struct {",
    "    pub const bridge = js.Bridge(Stub);",
    "    pub const Meta = struct {",
    `        pub const name = ${JSON.stringify(definition.name)};`,
    `        pub const exposure_contexts = &.{ ${exposureContexts(definition).map((context) => JSON.stringify(context)).join(", ")} };`,
    `        pub const secure_context = ${Boolean(definition.exposure?.secureContext)};`,
    "        pub const prototype_chain = bridge.prototypeChain();",
    "        pub var class_id: bridge.ClassId = undefined;",
    "        pub const enumerable = false;",
    ...(NATIVE_GLOBAL_NAMES.has(definition.name) ? ["        pub const skip_global = true;"] : []),
    "    };",
  ];
  const indexedGetter = indexedSpecialOperation(definition, "getter");
  const indexedSetter = indexedSpecialOperation(definition, "setter");
  const indexedDeleter = indexedSpecialOperation(definition, "deleter");
  const namedGetter = namedSpecialOperation(definition, "getter");
  const namedSetter = namedSpecialOperation(definition, "setter");
  const namedDeleter = namedSpecialOperation(definition, "deleter");
  if (indexedGetter) {
    if (indexedSetter || indexedDeleter) {
      lines.push(`    pub const @"[int]" = bridge.indexedWithSetterDeleter(Stub.indexedGet, null, ${indexedSetter ? "Stub.indexedSet" : "null"}, ${indexedDeleter ? "Stub.indexedDelete" : "null"}, .{ .null_as_undefined = true });`);
    } else {
      lines.push(`    pub const @"[int]" = bridge.indexed(Stub.indexedGet, null, .{ .null_as_undefined = true });`);
    }
  }
  if (namedGetter) {
    lines.push(`    pub const @"[str]" = bridge.namedIndexed(Stub.namedGet, ${namedSetter ? "Stub.namedSet" : "null"}, ${namedDeleter ? "Stub.namedDelete" : "null"}, null, .{ .null_as_undefined = true });`);
  }
  if (["interface", "callback-interface"].includes(definition.kind)) {
    lines.push(`    pub const constructor = bridge.constructor(Stub.init, .{ .length = ${minArity(members.filter((member) => member.kind === "constructor"))} });`);
  }
  let index = 0;
  for (const member of members) {
    const field = `member_${index++}`;
    const name = member.name ?? member.kind;
    // WebIDL namespace members are exposed on the namespace object. The
    // inventory may omit the implicit static flag, so derive it from the
    // definition kind before selecting handlers and bridge options.
    const staticMember = definition.kind === "namespace" || Boolean(member.static);
    if (member.kind === "constructor") continue;
    const memberKind = member.kind === "special-operation" && !["getter", "setter", "deleter"].includes(member.name)
      ? "operation"
      : member.kind;
    if (memberKind === "operation") {
      lines.push(`    pub const ${field} = bridge.function(${operationHandler(member, staticMember)}, .{ .length = ${minArity(member.overloads)},${staticMember ? " .static = true," : ""} .js_name = ${JSON.stringify(name)} });`);
    } else if (member.kind === "attribute") {
      const getter = accessorHandler(member, staticMember);
      const setter = member.readonly ? "null" : staticMember ? "Stub.setNullStatic" : "Stub.setNull";
      lines.push(`    pub const ${field} = bridge.accessor(${getter}, ${setter}, ${options(staticMember, name)});`);
    } else if (member.kind === "constant") {
      lines.push(`    pub const ${zigIdent(name)} = bridge.property(${/^-?(0x[0-9A-Fa-f]+|\d+)$/.test(String(member.value)) ? member.value : "null"}, .{ .template = true });`);
    } else if (["iterable", "async-iterable", "maplike", "setlike"].includes(member.kind)) {
      lines.push(`    pub const ${field} = bridge.iterator(Stub, .{ .async = ${member.kind === "async-iterable"} });`);
      if (["maplike", "setlike"].includes(member.kind)) {
        lines.push(`    pub const ${field}_size = bridge.accessor(Stub.getCollectionSize, null, .{ .js_name = "size" });`);
        for (const method of collectionMethods(member.kind)) {
          const handler = method === "get" ? "Stub.collectionGet" :
            method === "set" ? "Stub.collectionSet" :
            method === "has" ? "Stub.collectionHas" :
            method === "delete" ? "Stub.collectionDelete" :
            method === "clear" ? "Stub.collectionClear" :
            method === "forEach" ? "Stub.collectionForEach" : "Stub.emptyCollectionIterator";
          const arity = method === "get" || method === "has" || method === "delete" || method === "add" ? 1 : method === "set" ? 2 : method === "forEach" ? 1 : 0;
          lines.push(`    pub const ${field}_${method} = bridge.function(${handler}, .{ .length = ${arity}, .js_name = ${JSON.stringify(method)} });`);
        }
      }
    } else if (member.kind === "callable") {
      lines.push(`    pub const ${field} = bridge.callable(Stub.noop, .{});`);
    } else if (member.kind === "stringifier") {
      lines.push(`    pub const ${field} = bridge.function(Stub.returnEmptyString, .{ .js_name = "toString" });`);
    }
  }
  lines.push("};", "");
  return lines.join("\n");
}

async function existingInterfaceNames(actualPath) {
  if (!actualPath) return new Set();
  const actual = typeof actualPath === "string" ? await readJson(actualPath) : actualPath;
  return new Set((actual.interfaces ?? [])
    .filter((item) => {
      const file = item.source?.file ?? "";
      const generated = file.includes("generated_stubs") || file.includes("/modules/webref/") ||
        (file.includes("/modules/") && file.includes("/generated/"));
      return !generated;
    })
    .flatMap(interfaceNames));
}

async function existingInterfaces(actualPath) {
  if (!actualPath) return [];
  const actual = typeof actualPath === "string" ? await readJson(actualPath) : actualPath;
  return (actual.interfaces ?? []).filter((item) => {
    const file = item.source?.file ?? "";
    return !file.includes("generated_stubs") && !file.includes("/modules/webref/") &&
      !(file.includes("/modules/") && file.includes("/generated/"));
  });
}

async function writeGenerated(file, source) {
  try {
    const existing = await readFile(file, "utf8");
    if (!existing.startsWith(GENERATED_PREFIX)) throw new Error(`Refusing to overwrite handwritten file: ${file}`);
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
    if (source.startsWith(GENERATED_PREFIX)) await unlink(file);
  }
}

export async function generateZigStubs({ inventory, actual = null, output, aggregate = null, aggregates = null }) {
  const expected = typeof inventory === "string" ? await readJson(inventory) : inventory;
  const expectedDefinitions = materializeDefinitions(expected);
  const actualNames = await existingInterfaceNames(actual);
  const actualRecords = await existingInterfaces(actual);
  const actualByName = new Map(actualRecords.flatMap((item) => interfaceNames(item).map((name) => [name, item])));
  // Callback interfaces are WebIDL conversion contracts, not constructible
  // globals. Their runtime values are JavaScript functions/objects handled by
  // the callback conversion layer, so generating a second empty class for
  // them is both misleading and observable.
  const runtimeDefinitions = expectedDefinitions.filter((definition) =>
    ["interface", "namespace"].includes(definition.kind) &&
    definition.applicable !== false && !actualNames.has(definition.name)
  );
  const definitions = mergeDefinitions(runtimeDefinitions);
  const destination = resolve(output);
  await mkdir(destination, { recursive: true });
  const imports = [];
  const supplements = [];
  for (const definition of definitions.sort((a, b) => a.id.localeCompare(b.id))) {
    const fileName = `${sourceFolder(definition)}/generated/${fileSlug(definition.name)}.zig`;
    const file = join(destination, fileName);
    const relativePrefix = "../".repeat(fileName.split("/").length + 1);
    await writeGenerated(file, renderStub(definition, relativePrefix));
    imports.push({ definition, fileName });
  }
  for (const definition of expectedDefinitions.filter((item) =>
    ["interface", "namespace"].includes(item.kind) && item.applicable !== false && actualByName.has(item.name)
  )) {
    const ownerRecord = actualByName.get(definition.name);
    // A legacy WebIDL identity mapped to a canonical owner (for example
    // NodeRange -> AbstractRange) must not leave a second structural file
    // behind. The canonical owner's supplement already carries the review
    // state for the shared implementation.
    if (ownerRecord.name !== definition.name) continue;
    const owner = ownerRecord.source?.file ?? "unknown owner";
    const actualMembers = [...(ownerRecord.members ?? []), ...(ownerRecord.constructors ?? [])];
    const missing = (definition.members ?? []).filter((member) => !actualMembers.some((candidate) => sameMemberIdentity(member, candidate)));
    const unverified = (definition.members ?? []).filter((member) => actualMembers.some((candidate) => sameMemberIdentity(member, candidate)) &&
      !actualMembers.some((candidate) => sameMemberIdentity(member, candidate) && actualMemberMatches(member, candidate)));
    if (!missing.length && !unverified.length) continue;
    const fileName = `${sourceFolder(definition)}/generated/${fileSlug(definition.name)}.supplement.zig`;
    const file = join(destination, fileName);
    // modules/<spec>/generated -> webapi/types
    const definitionsByName = new Map(expectedDefinitions.map((item) => [item.name, item]));
    await writeGenerated(file, renderSupplement(definition, owner, missing, unverified, definitionsByName, "../../../"));
    supplements.push({ definition, fileName, missing: missing.length, unverified: unverified.length });
  }
  await removeStaleGenerated(destination, new Set([...imports, ...supplements].map((item) => join(destination, item.fileName))));
  const aggregatePaths = aggregates ?? (aggregate ? { page: aggregate } : {});
  for (const [context, aggregateFile] of Object.entries(aggregatePaths)) {
    const aggregatePath = resolve(aggregateFile);
    const selected = context === "page" ? imports : imports.filter((item) => contextMatches(item.definition, context));
    const lines = [
      GENERATED_MARKER,
      "// Generated from pinned WebRef inventory. Registration is appended after handwritten APIs.",
      `// Scope: ${selected.length} generated definitions for ${context}; WebRef inventory has ${expectedDefinitions.length} total definitions.`,
      "// Files are co-located under their WebRef specification owner folder.",
      "",
    ];
    for (const item of selected) {
      const importPath = relative(dirname(aggregatePath), join(destination, item.fileName)).split(sep).join("/");
      lines.push(`const ${fileSlug(item.definition.name)} = @import(\"${importPath}\");`);
    }
    lines.push("", "pub fn registerTypes() []const type {", "    return &.{");
    for (const item of selected) lines.push(`        ${fileSlug(item.definition.name)},`);
    lines.push("    };", "}", "");
    await writeGenerated(aggregatePath, lines.join("\n"));
  }
  return { generated: imports.length, supplements: supplements.length, supplementedMembers: supplements.reduce((total, item) => total + item.missing, 0), unverifiedMembers: supplements.reduce((total, item) => total + item.unverified, 0), output: destination, aggregate: aggregate ? resolve(aggregate) : null, aggregates: Object.fromEntries(Object.entries(aggregatePaths).map(([context, file]) => [context, resolve(file)])), names: imports.map((item) => item.definition.name) };
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const result = await generateZigStubs({ inventory: process.argv[2], actual: process.argv[3], output: process.argv[4], aggregate: process.argv[5] });
  process.stdout.write(`${JSON.stringify(result, null, 2)}\n`);
}
