const DEFINITION_KINDS = new Set([
  "interface",
  "callback-interface",
  "namespace",
  "interface-mixin",
  "dictionary",
  "enum",
  "typedef",
  "callback",
]);

const RUNTIME_KINDS = new Set(["interface", "callback-interface", "namespace"]);

function json(value) {
  return JSON.stringify(value ?? null);
}

function zigString(value) {
  return '"' + Array.from(Buffer.from(String(value ?? ""), "utf8"), (byte) => {
    if (byte === 34) return '\\"';
    if (byte === 92) return "\\\\";
    if (byte >= 32 && byte <= 126) return String.fromCharCode(byte);
    return `\\x${byte.toString(16).padStart(2, "0")}`;
  }).join("") + '"';
}

function sourceLine(source) {
  return Number.isInteger(source?.line) ? source.line : 0;
}

function sourceFile(source) {
  return source?.file ?? "unknown.idl";
}

function definitionMembers(inventory, definition) {
  const exact = inventory.members.filter((member) => member.interfaceId === definition.id);
  if (exact.length || definition.id) return exact;
  return inventory.members.filter((member) => member.interface === definition.name);
}

function exposureContexts(definition) {
  const contexts = definition.exposure?.contexts;
  return Array.isArray(contexts) ? contexts : [];
}

function compactArguments(argumentsList) {
  return (argumentsList ?? []).map((argument) => ({
    name: argument.name ?? null,
    type: argument.type ?? null,
    optional: Boolean(argument.optional),
    variadic: Boolean(argument.variadic),
    default: argument.default ?? null,
    extendedAttributes: argument.extendedAttributes ?? [],
  }));
}

function normalizeDefinition(inventory, definition, memberStart, members) {
  const values = Array.isArray(definition.values) ? definition.values : [];
  const valueStart = inventory.__valueCount;
  inventory.__valueCount += values.length;
  return {
    id: definition.id,
    name: definition.name,
    kind: definition.kind,
    category: definition.category ?? "OTHER",
    context: definition.context ?? null,
    source: { file: sourceFile(definition.source), line: sourceLine(definition.source) },
    applicable: definition.applicable ?? null,
    partial: Boolean(definition.partial),
    exposure: { contexts: exposureContexts(definition), secureContext: Boolean(definition.exposure?.secureContext) },
    inheritance: definition.inherited ?? null,
    inheritanceChain: definition.inheritanceChain ?? [],
    type: definition.type ?? definition.returnType ?? null,
    returnType: definition.returnType ?? null,
    arguments: compactArguments(definition.arguments),
    extendedAttributes: definition.extendedAttributes ?? [],
    memberStart,
    memberCount: members.length,
    valueStart,
    valueCount: values.length,
  };
}

function normalizeMember(member) {
  return {
    id: member.id,
    interfaceId: member.interfaceId ?? null,
    interface: member.interface ?? null,
    name: member.name ?? null,
    kind: member.kind,
    source: { file: sourceFile(member.source), line: sourceLine(member.source) },
    applicable: member.applicable ?? null,
    static: Boolean(member.static),
    readonly: Boolean(member.readonly),
    required: Boolean(member.required),
    variadic: Boolean(member.variadic),
    type: member.type ?? null,
    returnType: member.returnType ?? null,
    default: member.default ?? null,
    arguments: compactArguments(member.arguments),
    extendedAttributes: member.extendedAttributes ?? [],
  };
}

export function buildWebRefDescriptor(inventory) {
  if (!inventory || !Array.isArray(inventory.definitions) || !Array.isArray(inventory.members)) {
    throw new TypeError("Expected a WebRef/WebIDL inventory with definitions and members");
  }
  const invalid = inventory.definitions.find((definition) => !DEFINITION_KINDS.has(definition.kind));
  if (invalid) throw new TypeError(`Unsupported WebIDL definition kind: ${invalid.kind}`);

  const definitions = [];
  const members = [];
  const values = [];
  const sortedDefinitions = [...inventory.definitions].sort((a, b) => String(a.id).localeCompare(String(b.id), "en"));
  const working = { members: inventory.members, __valueCount: 0 };
  for (const definition of sortedDefinitions) {
    const definitionMembersList = definitionMembers(working, definition)
      .map(normalizeMember)
      .sort((a, b) => `${a.source.file}:${a.source.line}:${a.id}`.localeCompare(`${b.source.file}:${b.source.line}:${b.id}`, "en"));
    const memberStart = members.length;
    members.push(...definitionMembersList);
    definitions.push(normalizeDefinition(working, definition, memberStart, definitionMembersList));
    for (const value of definition.values ?? []) values.push({ definitionId: definition.id, value: String(value) });
  }

  const counts = {
    definitions: definitions.length,
    members: members.length,
    runtimeDefinitions: definitions.filter((definition) => RUNTIME_KINDS.has(definition.kind) && definition.applicable !== false).length,
    applicableDefinitions: definitions.filter((definition) => definition.applicable !== false).length,
    outOfScopeDefinitions: definitions.filter((definition) => definition.applicable === false).length,
    byKind: Object.fromEntries([...new Set(definitions.map((definition) => definition.kind))].sort().map((kind) => [kind, definitions.filter((definition) => definition.kind === kind).length])),
  };
  return {
    schemaVersion: 1,
    kind: "webref-descriptor",
    source: inventory.source ?? "webref",
    context: inventory.context ?? "Window",
    contentHash: inventory.contentHash ?? null,
    counts,
    definitions,
    members,
    values,
  };
}

function definitionRow(definition) {
  return `    .{ .id = ${zigString(definition.id)}, .name = ${zigString(definition.name)}, .kind = ${zigString(definition.kind)}, .category = ${zigString(definition.category)}, .context = ${zigString(definition.context)}, .source_file = ${zigString(definition.source.file)}, .source_line = ${definition.source.line}, .applicable = ${definition.applicable === null ? "null" : definition.applicable ? "true" : "false"}, .partial = ${definition.partial}, .exposure_json = ${zigString(json(definition.exposure))}, .extended_attributes_json = ${zigString(json(definition.extendedAttributes))}, .inheritance = ${zigString(definition.inheritance)}, .inheritance_chain_json = ${zigString(json(definition.inheritanceChain))}, .type_json = ${zigString(json(definition.type ?? null))}, .return_type = ${zigString(definition.returnType)}, .arguments_json = ${zigString(json(definition.arguments))}, .member_start = ${definition.memberStart}, .member_count = ${definition.memberCount}, .value_start = ${definition.valueStart}, .value_count = ${definition.valueCount} },`;
}

function memberRow(member) {
  return `    .{ .id = ${zigString(member.id)}, .interface_id = ${zigString(member.interfaceId)}, .interface_name = ${zigString(member.interface)}, .name = ${zigString(member.name)}, .kind = ${zigString(member.kind)}, .source_file = ${zigString(member.source.file)}, .source_line = ${member.source.line}, .applicable = ${member.applicable === null ? "null" : member.applicable ? "true" : "false"}, .static = ${member.static}, .readonly = ${member.readonly}, .required = ${member.required}, .variadic = ${member.variadic}, .type = ${zigString(member.type)}, .return_type = ${zigString(member.returnType)}, .default_value = ${zigString(member.default)}, .arguments_json = ${zigString(json(member.arguments))}, .extended_attributes_json = ${zigString(json(member.extendedAttributes))} },`;
}

export function renderZigDescriptor(descriptor) {
  const lines = [
    "// Koko generated WebIDL descriptor; status: METADATA; do not hand-edit.",
    "// This file describes the complete pinned WebRef inventory and is not a global registration list.",
    `// Definitions: ${descriptor.counts.definitions}; members: ${descriptor.counts.members}; runtime definitions: ${descriptor.counts.runtimeDefinitions}.`,
    "",
    `pub const schema_version: u32 = ${descriptor.schemaVersion};`,
    `pub const source = ${zigString(descriptor.source)};`,
    `pub const context = ${zigString(descriptor.context)};`,
    `pub const content_hash = ${zigString(descriptor.contentHash)};`,
    `pub const definition_count: usize = ${descriptor.counts.definitions};`,
    `pub const member_count: usize = ${descriptor.counts.members};`,
    `pub const runtime_definition_count: usize = ${descriptor.counts.runtimeDefinitions};`,
    `pub const applicable_definition_count: usize = ${descriptor.counts.applicableDefinitions};`,
    `pub const out_of_scope_definition_count: usize = ${descriptor.counts.outOfScopeDefinitions};`,
    "",
    "pub const Definition = struct {",
    "    id: []const u8,",
    "    name: []const u8,",
    "    kind: []const u8,",
    "    category: []const u8,",
    "    context: []const u8,",
    "    source_file: []const u8,",
    "    source_line: u32,",
    "    applicable: ?bool,",
    "    partial: bool,",
    "    exposure_json: []const u8,",
    "    extended_attributes_json: []const u8,",
    "    inheritance: []const u8,",
    "    inheritance_chain_json: []const u8,",
    "    return_type: []const u8,",
    "    arguments_json: []const u8,",
    "    member_start: usize,",
    "    member_count: usize,",
    "    value_start: usize,",
    "    value_count: usize,",
    "};",
    "",
    "pub const Member = struct {",
    "    id: []const u8,",
    "    interface_id: []const u8,",
    "    interface_name: []const u8,",
    "    name: []const u8,",
    "    kind: []const u8,",
    "    source_file: []const u8,",
    "    source_line: u32,",
    "    applicable: ?bool,",
    "    static: bool,",
    "    readonly: bool,",
    "    required: bool,",
    "    variadic: bool,",
    "    type: []const u8,",
    "    return_type: []const u8,",
    "    default_value: []const u8,",
    "    arguments_json: []const u8,",
    "    extended_attributes_json: []const u8,",
    "};",
    "",
    "pub const EnumValue = struct {",
    "    definition_id: []const u8,",
    "    value: []const u8,",
    "};",
    "",
    "pub const definitions = [_]Definition{",
    ...descriptor.definitions.map(definitionRow),
    "};",
    "",
    "pub const members = [_]Member{",
    ...descriptor.members.map(memberRow),
    "};",
    "",
    "pub const values = [_]EnumValue{",
    ...descriptor.values.map((value) => `    .{ .definition_id = ${zigString(value.definitionId)}, .value = ${zigString(value.value)} },`),
    "};",
    "",
  ];
  return lines.join("\n");
}
