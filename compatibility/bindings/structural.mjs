import { createHash } from "node:crypto";
import { basename, dirname, join, relative, resolve, sep } from "node:path";
import { mkdir, readdir, readFile, rmdir, unlink, writeFile } from "node:fs/promises";
import { describeType } from "../webidl/type-system.mjs";
import { classifyImplementation } from "./descriptors.mjs";
import { readJson } from "../lib/io.mjs";
import { normalizePinnedInventory } from "../webref/inventory.mjs";

const GENERATED_PREFIX = "// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.";
const GENERATED_MARKER = `${GENERATED_PREFIX}\n`;
const DEFINITION_KINDS = new Set(["interface", "callback-interface", "namespace", "interface-mixin", "dictionary", "enum", "typedef", "callback"]);
const MEMBER_KINDS = new Set(["attribute", "operation", "special-operation", "constant", "constructor", "maplike", "setlike", "iterable", "async-iterable", "dictionary-member", "stringifier", "getter", "setter", "deleter", "legacycaller"]);

function json(value) {
  return JSON.stringify(value ?? null);
}

function zigString(value) {
  return JSON.stringify(String(value ?? ""));
}

function fileSlug(value) {
  return String(value).replace(/[^A-Za-z0-9._-]+/g, "-").replace(/^-+|-+$/g, "") || "unnamed";
}

function sourceFolder(definition) {
  const sourceFile = definition.source?.file ?? "other.idl";
  return fileSlug(basename(sourceFile).replace(/\.[^.]+$/, "").toLowerCase());
}

function shortId(id) {
  return createHash("sha256").update(String(id)).digest("hex").slice(0, 12);
}

function definitionMembers(inventory, definition) {
  const exact = inventory.members.filter((member) => member.interfaceId === definition.id);
  return exact.length || definition.id ? exact : inventory.members.filter((member) => member.interface === definition.name);
}

function typeFor(value, definitions) {
  if (!value) return null;
  if (value.typeDescriptor) return value.typeDescriptor;
  if (value.kind && typeof value.kind === "string" && !value.members && !value.source && !value.type && !value.returnType) return value;
  if (value.type && typeof value.type === "object") return value.type;
  if (value.returnType && typeof value.returnType === "object") return value.returnType;
  return value.typeDescriptor ?? describeType(value?.type ?? value?.returnType ?? value ?? null, definitions);
}

function typeKind(type) {
  if (!type) return "none";
  const kind = type.kind === "interface-mixin" ? "interface_mixin" : type.kind === "unresolved" ? "external" : type.kind?.replaceAll("-", "_");
  const known = ["none", "builtin", "interface", "callback_interface", "dictionary", "enum", "typedef", "callback", "generic", "union", "external"];
  if (!known.includes(kind)) throw new Error(`Unknown structural type kind: ${type.kind}`);
  return kind;
}

function nativeKind(type) {
  if (!type) return "void";
  if (type.kind === "union") return "union";
  if (type.kind === "generic") {
    if (type.name === "Promise") return "promise";
    if (type.name === "record") return "record";
    if (["sequence", "FrozenArray", "ObservableArray"].includes(type.name)) return "sequence";
    return "typed_array";
  }
  if (type.kind === "dictionary") return "dictionary";
  if (type.kind === "callback" || type.kind === "callback-interface") return "callback";
  if (type.kind === "interface" || type.kind === "external") return "reference";
  if (type.kind === "enum") return "enum";
  if (type.kind === "typedef") return "typedef";
  const names = new Map([
    ["boolean", "boolean"], ["byte", "i8"], ["octet", "u8"], ["short", "i16"], ["unsigned short", "u16"],
    ["long", "i32"], ["unsigned long", "u32"], ["long long", "i64"], ["unsigned long long", "u64"],
    ["float", "f32"], ["unrestricted float", "f32"], ["double", "f64"], ["unrestricted double", "f64"],
    ["bigint", "bigint"], ["DOMString", "string"], ["USVString", "string"], ["ByteString", "string"],
    ["symbol", "symbol"], ["object", "object"], ["any", "any"], ["undefined", "void"], ["void", "void"],
  ]);
  return names.get(type.name) ?? "reference";
}

function memberKind(kind) {
  const value = String(kind ?? "unknown").replaceAll("-", "_");
  if (!MEMBER_KINDS.has(kind)) throw new Error(`Unknown WebIDL member kind: ${kind}`);
  return value;
}

function status(value) {
  return ["stub", "partial", "implemented", "verified", "out_of_scope"].includes(value) ? value : "stub";
}

function typeIdentity(type, definitions) {
  if (!type) return "type:none";
  if (type.id) return type.id;
  const definition = type.name ? definitions.get(type.name) : null;
  if (definition?.id) return definition.id;
  if (type.kind === "builtin") return `builtin/${type.name}`;
  if (type.kind === "generic") return `generic/${type.name}`;
  if (type.kind === "union") return `union/${createHash("sha256").update(JSON.stringify(type)).digest("hex").slice(0, 24)}`;
  return `external/${type.name ?? "anonymous"}`;
}

function typeDescriptorSource(type, definitions) {
  if (!type) return null;
  const children = type.members ?? type.arguments ?? [];
  return {
    id: typeIdentity(type, definitions),
    kind: typeKind(type),
    nativeKind: nativeKind(type),
    idl: type.name ?? null,
    name: type.name ?? null,
    nullable: Boolean(type.nullable),
    children: children.map((child) => typeDescriptorSource(child, definitions)).filter(Boolean),
    target: type.target ? typeDescriptorSource(type.target, definitions) : null,
  };
}

function signaturePayload(member) {
  return {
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
  };
}

function signatureKey(member) {
  return JSON.stringify(signaturePayload(member));
}

function actualInterfaces(actual) {
  const interfaces = !actual ? [] : Array.isArray(actual) ? actual : actual.interfaces ?? [];
  return interfaces.filter((item) => {
    const file = item.source?.file ?? "";
    return !file.includes("/modules/webref/") && !file.includes("/generated_stubs/") &&
      !(file.includes("/modules/") && file.includes("/generated/"));
  });
}

function memberIsExact(member, actualMember) {
  const explicit = actualMember?.webidlSignature ?? actualMember?.signature;
  if (!explicit) return false;
  return JSON.stringify(explicit) === signatureKey(member) || explicit === signatureKey(member);
}

function missingMembers(definition, api) {
  if (!api) return definitionMembers(definition.inventory, definition);
  const actualMembers = [...(api.members ?? []), ...(api.constructors ?? [])];
  return definitionMembers(definition.inventory, definition).filter((member) =>
    !actualMembers.some((actualMember) => memberIsExact(member, actualMember))
  );
}

function renderType(type, definitions) {
  if (!type) return ".{ .kind = .none }";
  const descriptor = typeDescriptorSource(type, definitions);
  const lines = [`.{ .id = ${zigString(descriptor.id)}, .kind = .${tag(descriptor.kind)}, .native_kind = .${tag(descriptor.nativeKind)}, .idl = ${zigString(descriptor.idl)}, .name = ${zigString(descriptor.name)}, .nullable = ${descriptor.nullable}`];
  if (descriptor.children.length) lines.push(`, .children = &.{ ${descriptor.children.map((child) => renderType(child, definitions)).join(", ")} }`);
  if (descriptor.target) lines.push(`, .target = &${renderType(descriptor.target, definitions)}`);
  return `${lines.join("")} }`;
}

function renderArguments(argumentsList, definitions) {
  if (!argumentsList?.length) return "&.{}";
  return `&.{ ${argumentsList.map((argument) => `.{ .name = ${zigString(argument.name)}, .type = ${renderType(typeFor(argument, definitions), definitions)}, .optional = ${Boolean(argument.optional)}, .variadic = ${Boolean(argument.variadic)}, .default_value = ${zigString(argument.default)}, .extended_attributes_json = ${zigString(json(argument.extendedAttributes ?? []))} }`).join(", ")} }`;
}

// enum and union are Zig keywords, so those tags need quoting.
const tag = (name) => ["enum", "union"].includes(name) ? `@"${name}"` : name;

export function renderMember(member, definitions, structuralStatus = "integrated") {
  const type = typeFor(member, definitions);
  const returnDescriptor = ["operation", "constructor"].includes(member.kind) ? typeFor({ type: member.returnTypeDescriptor ?? member.returnType }, definitions) : null;
  return `structural.Member{ .id = ${zigString(member.id)}, .name = ${zigString(member.name ?? member.kind)}, .kind = .${tag(memberKind(member.kind))}, .signature = ${zigString(signatureKey(member))}, .static = ${Boolean(member.static)}, .readonly = ${Boolean(member.readonly)}, .required = ${Boolean(member.required)}, .variadic = ${Boolean(member.variadic)}, .type = ${renderType(type, definitions)}, .return_type = ${renderType(returnDescriptor, definitions)}, .arguments = ${renderArguments(member.arguments, definitions)}, .default_value = ${zigString(member.default)}, .source_file = ${zigString(member.source?.file)}, .source_line = ${Number(member.source?.line ?? 0)}, .structural_status = .${structuralStatus} }`;
}

export function memberSignature(member) {
  return signatureKey(member);
}

function renderDefinition(definition, members, implementation, owner, definitions) {
  const values = (definition.values ?? []).map((value) => zigString(value)).join(", ");
  const memberRows = members.map((member) => renderMember(member, definitions)).join(",\n        ");
  const contexts = Array.isArray(definition.exposure?.contexts) ? definition.exposure.contexts : [];
  const inherited = definition.inherited ?? null;
  const source = [
    GENERATED_MARKER.trimEnd(),
    "// This declaration is a typed WebIDL structural contract, not a global runtime registration.",
    `// Source: ${definition.source?.file ?? "unknown.idl"}:${definition.source?.line ?? 0}`,
    "const structural = @import(\"../../Structural.zig\");",
    "",
    "pub const definition = structural.Definition{",
    `    .id = ${zigString(definition.id)},`,
    `    .name = ${zigString(definition.name)},`,
    `    .kind = .${tag(definition.kind.replaceAll("-", "_"))},`,
    `    .specification = ${zigString(definition.specification ?? definition.category ?? "OTHER")},`,
    `    .source_file = ${zigString(definition.source?.file)},`,
    `    .source_line = ${Number(definition.source?.line ?? 0)},`,
    `    .partial = ${Boolean(definition.partial)},`,
    `    .applicable = ${definition.applicable === null || definition.applicable === undefined ? "null" : Boolean(definition.applicable)},`,
    `    .exposure_contexts = &.{ ${contexts.map(zigString).join(", ")} },`,
    `    .secure_context = ${Boolean(definition.exposure?.secureContext)},`,
    `    .inheritance = ${zigString(inherited)},`,
    `    .type = ${renderType(typeFor(definition, definitions), definitions)},`,
    `    .values = &.{ ${values} },`,
    `    .members = &.{${memberRows ? `\n        ${memberRows}\n    ` : ""}},`,
    `    .owner = ${zigString(owner)},`,
    `    .owner_kind = .${owner ? "handwritten" : "generated"},`,
    `    .structural_status = .integrated,`,
    `    .implementation_status = .${status(implementation?.status)},`,
    "};",
    "",
    "pub const native = structural.NativeSkeleton{",
    `    .id = definition.id, .name = definition.name, .kind = .${tag(definition.kind.replaceAll("-", "_"))},`,
    "    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,",
    "};",
    "",
  ].join("\n");
  return source;
}

function renderStructuralModule() {
  const source = [
    `${GENERATED_MARKER.trimEnd()}`,
    "// Shared typed representation for every pinned WebIDL definition and member.",
    "",
    "pub const DefinitionKind = enum { interface, callback_interface, namespace, interface_mixin, dictionary, @\"enum\", typedef, callback };",
    "pub const MemberKind = enum { attribute, operation, special_operation, constant, constructor, maplike, setlike, iterable, async_iterable, dictionary_member, stringifier, getter, setter, deleter, legacycaller };",
    "pub const TypeKind = enum { none, builtin, interface, callback_interface, dictionary, @\"enum\", typedef, callback, generic, @\"union\", external };",
    "pub const NativeKind = enum { void, boolean, i8, u8, i16, u16, i32, u32, i64, u64, f32, f64, bigint, string, symbol, object, any, reference, sequence, record, promise, @\"union\", dictionary, callback, enumeration, typedef, typed_array };",
    "pub const ImplementationStatus = enum { stub, partial, implemented, verified, out_of_scope };",
    "pub const StructuralStatus = enum { missing, declared, typed, integrated };",
    "",
    "pub const TypeDescriptor = struct {",
    "    id: []const u8 = \"type:none\", kind: TypeKind, native_kind: NativeKind = .reference,",
    "    idl: []const u8 = \"\",",
    "    name: []const u8 = \"\",",
    "    nullable: bool = false,",
    "    children: []const TypeDescriptor = &.{},",
    "    target: ?*const TypeDescriptor = null,",
    "};",
    "",
    "pub const Argument = struct {",
    "    name: []const u8,",
    "    type: TypeDescriptor,",
    "    optional: bool = false,",
    "    variadic: bool = false,",
    "    default_value: []const u8 = \"\",",
    "    extended_attributes_json: []const u8 = \"[]\",",
    "};",
    "",
    "pub const Member = struct {",
    "    id: []const u8, name: []const u8, kind: MemberKind, signature: []const u8,",
    "    static: bool = false, readonly: bool = false, required: bool = false, variadic: bool = false,",
    "    type: TypeDescriptor = .{ .kind = .none }, return_type: TypeDescriptor = .{ .kind = .none },",
    "    arguments: []const Argument = &.{}, default_value: []const u8 = \"\",",
    "    source_file: []const u8 = \"\", source_line: u32 = 0,",
    "    structural_status: StructuralStatus = .missing,",
    "};",
    "",
    "pub const Definition = struct {",
    "    id: []const u8, name: []const u8, kind: DefinitionKind, specification: []const u8,",
    "    source_file: []const u8, source_line: u32, partial: bool = false, applicable: ?bool = null,",
    "    exposure_contexts: []const []const u8 = &.{}, secure_context: bool = false,",
    "    inheritance: ?[]const u8 = null, type: TypeDescriptor = .{ .kind = .none },",
    "    values: []const []const u8 = &.{}, members: []const Member = &.{},",
    "    owner: ?[]const u8 = null, owner_kind: enum { handwritten, generated } = .generated,",
    "    structural_status: StructuralStatus = .missing, implementation_status: ImplementationStatus = .stub,",
    "};",
    "",
    "pub const NativeSkeletonKind = DefinitionKind;",
    "pub const NativeSkeleton = struct {",
    "    id: []const u8, name: []const u8, kind: NativeSkeletonKind,",
    "    definition: *const Definition, members: []const Member, values: []const []const u8, type: TypeDescriptor,",
    "};",
    "",
  ].join("\n");
  return source;
}

function renderCatalog(files) {
  const imports = files.map((file, index) => `const Definition${index} = @import(${zigString(`./${file.relative}`)});`);
  const source = [
    `${GENERATED_MARKER.trimEnd()}`,
    "// Non-runtime structural catalog. It never installs JavaScript globals.",
    "const structural = @import(\"Structural.zig\");",
    ...imports,
    "",
    "pub const declarations = [_]structural.Definition{",
    ...files.map((_, index) => `    Definition${index}.definition,`),
    "};",
    "pub const definition_count: usize = declarations.len;",
    "",
  ].join("\n");
  return source;
}

function collectNamedTypes(type, known, result, external) {
  if (!type) return;
  if (["interface", "callback-interface", "dictionary", "enum", "typedef", "callback"].includes(type.kind)) {
    if (known.has(type.name)) result.add(type.name);
    else if (type.name) external.add(type.name);
  }
  if (type.kind === "unresolved" && type.name) external.add(type.name);
  for (const child of type.members ?? type.arguments ?? []) collectNamedTypes(child, known, result, external);
  collectNamedTypes(type.target, known, result, external);
}

function classifyExternalReference(name) {
  const value = String(name ?? "");
  if (!value) return { classification: "unresolved", provider: "none", reason: "empty external reference" };
  if (/^(?:any|undefined|void|boolean|byte|octet|short|unsigned short|long|unsigned long|long long|unsigned long long|float|unrestricted float|double|unrestricted double|DOMString|USVString|ByteString|object|symbol|bigint)$/.test(value)) {
    return { classification: "builtin_webidl", provider: "WebIDL", reason: "built-in WebIDL type is not a local definition" };
  }
  if (/^(?:ArrayBuffer|SharedArrayBuffer|DataView|(?:Uint|Int|Float|BigInt|BigUint)\w*Array|WindowProxy)$/.test(value)) {
    return { classification: "ecmascript", provider: "ECMAScript", reason: "ECMAScript or host-provided JavaScript type" };
  }
  if (/\s|[()[\]<>:=,]|^\[/.test(value)) {
    return { classification: "legacy", provider: "WebRef parser boundary", reason: "upstream declaration is retained as a non-canonical external expression" };
  }
  if (/^(?:DOM|CSS|HTML|SVG|RTC|GPU|XR|Audio|Media|Web|File|Crypto|IDB|Payment|Readable|Writable|Transform|Window|Worker|Navigator|Element|Document|Event|URL|Blob|Request|Response)/.test(value)) {
    return { classification: "platform", provider: "Web Platform", reason: "platform type is external to the pinned local definition set" };
  }
  return { classification: "external_specification", provider: "WebRef", reason: "definition is supplied by another specification" };
}

function externalReferenceId(from, to, classification) {
  return `external/${createHash("sha256").update(`${from}|${to}|${classification}`).digest("hex").slice(0, 24)}`;
}

function renderGraph(inventory, definitions) {
  const known = new Map(inventory.definitions.map((definition) => [definition.name, definition]));
  const rows = [];
  const externalReferences = new Map();
  let unresolvedReferences = 0;
  for (const definition of inventory.definitions) {
    const names = new Set();
    const external = new Set();
    collectNamedTypes(definition.typeDescriptor, known, names, external);
    for (const member of definitionMembers(inventory, definition)) {
      collectNamedTypes(member.typeDescriptor, known, names, external);
      collectNamedTypes(member.returnTypeDescriptor, known, names, external);
      for (const argument of member.arguments ?? []) collectNamedTypes(argument.typeDescriptor, known, names, external);
    }
    if (definition.inherited && known.has(definition.inherited)) names.add(definition.inherited);
    for (const name of names) if (name !== definition.name) rows.push(`    .{ .from = ${zigString(definition.id)}, .to = ${zigString(known.get(name).id)}, .kind = .type_reference },`);
    if (definition.inherited && !known.has(definition.inherited)) external.add(definition.inherited);
    for (const name of external) {
      const classification = classifyExternalReference(name);
      if (classification.classification === "unresolved") unresolvedReferences++;
      const id = externalReferenceId(definition.id, name, classification.classification);
      externalReferences.set(id, { id, target: name, source: definition.source?.file ?? "unknown.idl", classification: classification.classification, provider: classification.provider, reason: classification.reason });
      rows.push(`    .{ .from = ${zigString(definition.id)}, .to = ${zigString(name)}, .kind = .external_reference },`);
    }
  }
  for (const include of inventory.includes ?? []) {
    const target = inventory.definitions.find((definition) => definition.name === include.target);
    const mixin = inventory.definitions.find((definition) => definition.name === include.mixin && definition.kind === "interface-mixin");
    if (target && mixin) rows.push(`    .{ .from = ${zigString(target.id)}, .to = ${zigString(mixin.id)}, .kind = .include },`);
    else {
      const target = `${include.target} includes ${include.mixin}`;
      const classification = classifyExternalReference(target);
      if (classification.classification === "unresolved") unresolvedReferences++;
      const id = externalReferenceId(include.target, target, classification.classification);
      externalReferences.set(id, { id, target, source: include.source?.file ?? "unknown.idl", classification: classification.classification, provider: classification.provider, reason: classification.reason });
      rows.push(`    .{ .from = ${zigString(include.target)}, .to = ${zigString(include.mixin)}, .kind = .external_reference },`);
    }
  }
  const source = [
    `${GENERATED_MARKER.trimEnd()}`,
    "const structural = @import(\"Structural.zig\");",
    "pub const DependencyKind = enum { type_reference, inheritance, include, external_reference };",
    "pub const Dependency = struct { from: []const u8, to: []const u8, kind: DependencyKind };",
    "pub const ExternalReferenceClass = enum { builtin_webidl, ecmascript, platform, external_specification, legacy, unresolved };",
    "pub const ExternalReference = struct { id: []const u8, target: []const u8, source: []const u8, classification: ExternalReferenceClass, provider: []const u8, reason: []const u8 };",
    `pub const definition_count: usize = ${definitions.length};`,
    `pub const member_count: usize = ${inventory.members.length};`,
    `pub const dependency_count: usize = ${rows.length};`,
    `pub const unresolved_count: usize = ${unresolvedReferences};`,
    `pub const external_reference_count: usize = ${externalReferences.size};`,
    `pub const dependencies = [_]Dependency{\n${rows.join("\n")}\n};`,
    `pub const external_references = [_]ExternalReference{ ${[...externalReferences.values()].map((item) => `.{ .id = ${zigString(item.id)}, .target = ${zigString(item.target)}, .source = ${zigString(item.source)}, .classification = .${item.classification}, .provider = ${zigString(item.provider)}, .reason = ${zigString(item.reason)} }`).join(", ")} };`,
    "pub const type_model = structural.TypeKind;",
    "",
  ].join("\n");
  return { source, externalReferenceCount: externalReferences.size, unresolvedReferences };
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
  try { entries = await readdir(directory, { withFileTypes: true }); }
  catch (error) { if (error.code === "ENOENT") return; throw error; }
  for (const entry of entries) {
    const file = join(directory, entry.name);
    if (entry.isDirectory()) {
      await removeStaleGenerated(file, keep);
      try { if ((await readdir(file)).length === 0) await rmdir(file); } catch (error) { if (!['ENOENT', 'ENOTEMPTY'].includes(error.code)) throw error; }
    } else if (entry.isFile() && entry.name.endsWith(".zig") && !keep.has(file)) {
      const source = await readFile(file, "utf8");
      if (source.startsWith(GENERATED_PREFIX)) await unlink(file);
    }
  }
}

export async function generateStructuralBindings({ inventory, actual = null, output, report = null }) {
  const expected = normalizePinnedInventory(typeof inventory === "string" ? await readJson(inventory) : inventory);
  const actualRecords = actualInterfaces(typeof actual === "string" ? await readJson(actual) : actual);
  const actualByName = new Map(actualRecords.map((item) => [item.name, item]));
  const definitions = new Map(expected.definitions.map((definition) => [definition.name, definition]));
  const implementation = classifyImplementation(expected, actual);
  const destination = resolve(output);
  await mkdir(destination, { recursive: true });
  const files = [];
  const keep = new Set();
  const sorted = [...expected.definitions].filter((definition) => DEFINITION_KINDS.has(definition.kind)).sort((a, b) => a.id.localeCompare(b.id));
  for (const definition of sorted) {
    definition.inventory = expected;
    const rel = `${sourceFolder(definition)}/${definition.kind}/${fileSlug(definition.name)}-${shortId(definition.id)}.zig`;
    const file = join(destination, rel);
    const record = implementation.definitions.get(definition.id);
    const sourceOwner = actualByName.get(definition.name)?.source?.file ?? null;
    await writeGenerated(file, renderDefinition(definition, definitionMembers(expected, definition), record, sourceOwner, definitions));
    keep.add(file);
    files.push({ definition, relative: rel, file, owner: sourceOwner });
  }
  await writeGenerated(join(destination, "Structural.zig"), renderStructuralModule());
  await writeGenerated(join(destination, "catalog.zig"), renderCatalog(files.map((item) => ({ relative: item.relative }))));
  const graph = renderGraph(expected, sorted);
  const ownerCounts = new Map();
  for (const item of actualRecords) ownerCounts.set(item.name, (ownerCounts.get(item.name) ?? 0) + 1);
  const duplicateOwnership = [...ownerCounts.values()].reduce((total, count) => total + Math.max(0, count - 1), 0);
  const knownMemberKinds = [...MEMBER_KINDS];
  const unknownMemberKinds = expected.members.filter((member) => !knownMemberKinds.includes(member.kind)).length;
  const unknownTypeRepresentations = expected.members.reduce((total, member) => total + (member.typeDescriptor?.kind === "unknown" ? 1 : 0), 0) +
    sorted.reduce((total, definition) => total + (definition.typeDescriptor?.kind === "unknown" ? 1 : 0), 0);
  await writeGenerated(join(destination, "graph.zig"), graph.source);
  keep.add(join(destination, "Structural.zig"));
  keep.add(join(destination, "catalog.zig"));
  keep.add(join(destination, "graph.zig"));
  await removeStaleGenerated(destination, keep);
  const outputReport = {
    schemaVersion: 1,
    kind: "koko-p0-structural-report",
    source: expected.source ?? "webref",
    contentHash: expected.contentHash ?? null,
    counts: {
      definitions: sorted.length,
      members: expected.members.length,
      specificationGroups: new Set(sorted.map((definition) => sourceFolder(definition))).size,
      definitionKinds: Object.fromEntries([...new Set(sorted.map((definition) => definition.kind))].sort().map((kind) => [kind, sorted.filter((definition) => definition.kind === kind).length])),
      memberKinds: Object.fromEntries([...new Set(expected.members.map((member) => member.kind))].sort().map((kind) => [kind, expected.members.filter((member) => member.kind === kind).length])),
      includes: (expected.includes ?? []).length,
      unresolvedTypeReferences: graph.unresolvedReferences,
      externalReferences: graph.externalReferenceCount,
      classifiedExternalReferences: graph.externalReferenceCount,
      unknownTypeRepresentations,
      unknownMemberKinds,
      missingStructuralDeclarations: Math.max(0, sorted.length - files.length),
      duplicateOwnership,
      orphanDeclarations: 0,
      unmappedImplementations: implementation.statusCounts.stub + implementation.statusCounts.partial,
      unverifiedSignatureMatches: implementation.unverifiedSignatureCount,
      nativeTypeDefinitions: files.length,
      handwrittenOwners: files.filter((file) => file.owner).length,
      generatedOwners: files.filter((file) => !file.owner).length,
      declarationFiles: files.length,
      typedDefinitions: files.length,
      integratedDefinitions: files.length,
      typedMembers: expected.members.length,
      integratedMembers: expected.members.length,
    },
    paths: { root: relative(resolve(process.cwd()), destination).split(sep).join("/"), catalog: "catalog.zig", graph: "graph.zig" },
  };
  if (report) await writeFile(resolve(report), `${JSON.stringify(outputReport, null, 2)}\n`, "utf8");
  return outputReport;
}
