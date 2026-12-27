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
import { describeType } from "../webidl/type-system.mjs";
import { normalizePinnedInventory } from "../webref/inventory.mjs";

const RUNTIME_KINDS = new Set(["interface", "callback-interface", "namespace"]);
const IMPLEMENTATION_STATUSES = ["stub", "partial", "implemented", "verified", "out_of_scope"];
const STRUCTURAL_STATUSES = ["missing", "declared", "typed", "integrated"];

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
    typeDescriptor: argument.typeDescriptor ?? null,
  }));
}

function typeDescriptor(value, inventory) {
  if (value?.typeDescriptor) return value.typeDescriptor;
  const definitions = new Map(inventory.definitions.map((definition) => [definition.name, definition]));
  return describeType(value?.type ?? value?.returnType ?? value ?? null, definitions);
}

function structuralStatusForDefinition(definition, members) {
  if (!definition) return "missing";
  if (!members) return "declared";
  return members.every((member) => member.structuralStatus === "integrated") ? "integrated" : "typed";
}

function structuralStatusForMember(member) {
  return member ? "integrated" : "missing";
}

function actualInterfaces(actual) {
  const interfaces = !actual ? [] : Array.isArray(actual) ? actual : Array.isArray(actual.interfaces) ? actual.interfaces : [];
  return interfaces.filter((item) => {
    const file = item.source?.file ?? "";
    return !file.includes("/modules/webref/") && !file.includes("/generated_stubs/") &&
      !(file.includes("/modules/") && file.includes("/generated/"));
  });
}

function publicInterfaceNames(api) {
  return [api?.name, api?.meta?.webidl_name]
    .filter((name) => typeof name === "string" && name.length > 0);
}

function memberKey(member) {
  const special = Array.isArray(member.modifiers) ? member.modifiers : member.special ? [member.special] : [];
  return JSON.stringify({
    kind: member.kind ?? null,
    name: member.name ?? null,
    static: Boolean(member.static),
    special: special.filter((value) => ["getter", "setter", "deleter", "legacycaller", "stringifier", "static"].includes(value)).sort(),
    type: member.type ?? null,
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

function actualMemberKeys(api) {
  const keys = new Set();
  for (const member of [...(api?.members ?? []), ...(api?.constructors ?? [])]) {
    if (member.webidlSignature ?? member.signature) {
      keys.add(typeof (member.webidlSignature ?? member.signature) === "string" ? (member.webidlSignature ?? member.signature) : JSON.stringify(member.webidlSignature ?? member.signature));
      continue;
    }
    keys.add(memberKey({
      kind: member.kind,
      name: member.name ?? member.declaredName ?? null,
      static: member.static ?? member.binding?.static,
      special: member.special,
      type: member.type,
      returnType: member.returnType,
      arguments: member.arguments,
    }));
  }
  return keys;
}

function actualMemberRecords(apis) {
  return apis.flatMap((api) => [...(api?.members ?? []), ...(api?.constructors ?? [])]);
}

function sameMemberIdentity(expected, actual) {
  return expected.kind === actual.kind &&
    (expected.name ?? expected.kind) === (actual.name ?? actual.declaredName ?? actual.kind) &&
    Boolean(expected.static) === Boolean(actual.static ?? actual.binding?.static);
}

function referencedNames(type, knownNames) {
  const result = new Set();
  for (const match of String(type ?? "").matchAll(/[A-Za-z_][A-Za-z0-9_]*/g)) {
    if (knownNames.has(match[0])) result.add(match[0]);
  }
  return result;
}

function implementationIndex(inventory, actual) {
  const actualByName = new Map();
  for (const item of actualInterfaces(actual)) {
    for (const name of publicInterfaceNames(item)) {
      const list = actualByName.get(name) ?? [];
      list.push(item);
      actualByName.set(name, list);
    }
  }
  const knownNames = new Set(inventory.definitions.map((definition) => definition.name));
  const definitionByName = new Map(inventory.definitions.map((definition) => [definition.name, definition.id]));
  const definitions = new Map();
  const members = new Map();
  const statusCounts = Object.fromEntries(IMPLEMENTATION_STATUSES.map((status) => [status, 0]));
  const memberStatusCounts = Object.fromEntries(IMPLEMENTATION_STATUSES.map((status) => [status, 0]));
  let unverifiedSignatureCount = 0;

  for (const definition of inventory.definitions) {
    const apis = actualByName.get(definition.name) ?? [];
    const api = apis[0] ?? null;
    const runtime = RUNTIME_KINDS.has(definition.kind) && definition.applicable !== false;
    const definitionMembers = inventory.members.filter((member) => member.interfaceId === definition.id);
    const actualMembers = actualMemberRecords(apis);
    const apiKeys = new Set();
    for (const item of apis) for (const key of actualMemberKeys(item)) apiKeys.add(key);
    const missing = [];
    const unverifiedSignatures = [];
    const dependencyNames = new Set();
    for (const type of [definition.type, definition.returnType, ...(definition.arguments ?? []).map((argument) => argument.type)]) {
      for (const name of referencedNames(type, knownNames)) dependencyNames.add(name);
    }

    let definitionStatus;
    if (!runtime) definitionStatus = "out_of_scope";
    else if (!api) definitionStatus = "stub";
    else {
      for (const member of definitionMembers) {
        const present = actualMembers.some((candidate) => sameMemberIdentity(member, candidate));
        if (!present) missing.push(member.id);
        else if (!apiKeys.has(memberKey(member))) unverifiedSignatures.push(member.id);
        for (const argument of member.arguments ?? []) for (const name of referencedNames(argument.type, knownNames)) dependencyNames.add(name);
        for (const name of referencedNames(member.type ?? member.returnType, knownNames)) dependencyNames.add(name);
      }
      const noop = apis.some((item) => item.signals?.noop === true) ||
        apis.flatMap((item) => [...(item.members ?? []), ...(item.constructors ?? [])]).some((item) => item.signals?.noop === true);
      definitionStatus = missing.length || noop ? "partial" : "implemented";
    }

    const owner = api?.source?.file ?? null;
    const dependencies = [...dependencyNames]
      .filter((name) => name !== definition.name && definitionByName.has(name))
      .map((name) => definitionByName.get(name)).sort();
    definitions.set(definition.id, {
      status: definitionStatus,
      owner,
      ownerKind: api ? "handwritten" : runtime ? "generated" : "metadata",
      missingImplementation: missing.sort(),
      unverifiedSignatures: unverifiedSignatures.sort(),
      dependencies,
    });
    statusCounts[definitionStatus] += 1;
    unverifiedSignatureCount += unverifiedSignatures.length;

    for (const member of definitionMembers) {
      const present = actualMembers.some((candidate) => sameMemberIdentity(member, candidate));
      const exact = apiKeys.has(memberKey(member));
      const memberStatus = !runtime ? "out_of_scope" : !api ? "stub" : !present ? "stub" : "implemented";
      const memberDependencies = new Set();
      for (const type of [member.type, member.returnType, ...(member.arguments ?? []).map((argument) => argument.type)]) {
        for (const name of referencedNames(type, knownNames)) if (name !== definition.name && definitionByName.has(name)) memberDependencies.add(definitionByName.get(name));
      }
      members.set(member.id, {
        status: memberStatus,
        owner,
        ownerKind: api ? "handwritten" : runtime ? "generated" : "metadata",
        missingImplementation: memberStatus === "stub" ? [member.id] : [],
        unverifiedSignature: Boolean(runtime && api && present && !exact),
        dependencies: [...memberDependencies].sort(),
      });
      memberStatusCounts[memberStatus] += 1;
    }
  }
  return { definitions, members, statusCounts, memberStatusCounts, unverifiedSignatureCount };
}

export function classifyImplementation(inventory, actual = null) {
  return implementationIndex(inventory, actual);
}

function normalizeImplementation(record) {
  const status = IMPLEMENTATION_STATUSES.includes(record?.status) ? record.status : "stub";
  return {
    status,
    owner: record?.owner ?? null,
    ownerKind: record?.ownerKind ?? "metadata",
    missingImplementation: [...(record?.missingImplementation ?? [])].sort(),
    unverifiedSignatures: [...(record?.unverifiedSignatures ?? [])].sort(),
    unverifiedSignature: Boolean(record?.unverifiedSignature),
    dependencies: [...(record?.dependencies ?? [])].sort(),
  };
}

function normalizeDefinition(inventory, definition, memberStart, members, implementation) {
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
    typeDescriptor: typeDescriptor(definition, inventory),
    returnType: definition.returnType ?? null,
    arguments: compactArguments(definition.arguments),
    extendedAttributes: definition.extendedAttributes ?? [],
    memberStart,
    memberCount: members.length,
    valueStart,
    valueCount: values.length,
    specification: definition.specification ?? definition.source?.spec ?? definition.category ?? "OTHER",
    structuralStatus: structuralStatusForDefinition(definition, members),
    implementation: normalizeImplementation(implementation),
  };
}

function normalizeMember(member, implementation) {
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
    typeDescriptor: typeDescriptor(member, { definitions: [] }),
    default: member.default ?? null,
    arguments: compactArguments(member.arguments),
    extendedAttributes: member.extendedAttributes ?? [],
    structuralStatus: structuralStatusForMember(member),
    implementation: normalizeImplementation(implementation),
  };
}

export function buildWebRefDescriptor(inventory, { actual = null } = {}) {
  inventory = normalizePinnedInventory(inventory);
  if (!inventory || !Array.isArray(inventory.definitions) || !Array.isArray(inventory.members)) {
    throw new TypeError("Expected a WebRef/WebIDL inventory with definitions and members");
  }
  const invalid = inventory.definitions.find((definition) => !DEFINITION_KINDS.has(definition.kind));
  if (invalid) throw new TypeError(`Unsupported WebIDL definition kind: ${invalid.kind}`);

  const definitions = [];
  const members = [];
  const values = [];
  const implementation = implementationIndex(inventory, actual);
  const sortedDefinitions = [...inventory.definitions].sort((a, b) => String(a.id).localeCompare(String(b.id), "en"));
  const working = { members: inventory.members, definitions: inventory.definitions, __valueCount: 0 };
  for (const definition of sortedDefinitions) {
    const definitionMembersList = definitionMembers(working, definition)
      .map((member) => normalizeMember(member, implementation.members.get(member.id)))
      .sort((a, b) => `${a.source.file}:${a.source.line}:${a.id}`.localeCompare(`${b.source.file}:${b.source.line}:${b.id}`, "en"));
    const memberStart = members.length;
    members.push(...definitionMembersList);
    definitions.push(normalizeDefinition(working, definition, memberStart, definitionMembersList, implementation.definitions.get(definition.id)));
    for (const value of definition.values ?? []) values.push({ definitionId: definition.id, value: String(value) });
  }

  const counts = {
    definitions: definitions.length,
    members: members.length,
    runtimeDefinitions: definitions.filter((definition) => RUNTIME_KINDS.has(definition.kind) && definition.applicable !== false).length,
    applicableDefinitions: definitions.filter((definition) => definition.applicable !== false).length,
    outOfScopeDefinitions: definitions.filter((definition) => definition.applicable === false).length,
    byKind: Object.fromEntries([...new Set(definitions.map((definition) => definition.kind))].sort().map((kind) => [kind, definitions.filter((definition) => definition.kind === kind).length])),
    implementation: {
      definitions: implementation.statusCounts,
      members: implementation.memberStatusCounts,
      structuralCompleteness: {
        definitions: {
          missing: definitions.filter((definition) => definition.structuralStatus === "missing").length,
          declared: definitions.filter((definition) => definition.structuralStatus === "declared").length,
          typed: definitions.filter((definition) => definition.structuralStatus === "typed").length,
          integrated: definitions.filter((definition) => definition.structuralStatus === "integrated").length,
          total: definitions.length,
        },
        members: {
          missing: members.filter((member) => member.structuralStatus === "missing").length,
          declared: members.filter((member) => member.structuralStatus === "declared").length,
          typed: members.filter((member) => member.structuralStatus === "typed").length,
          integrated: members.filter((member) => member.structuralStatus === "integrated").length,
          total: members.length,
        },
      },
      functionalCompleteness: {
        verifiedDefinitions: implementation.statusCounts.verified,
        verifiedMembers: implementation.memberStatusCounts.verified,
      },
    },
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
  return `    .{ .id = ${zigString(definition.id)}, .name = ${zigString(definition.name)}, .kind = ${zigString(definition.kind)}, .category = ${zigString(definition.category)}, .context = ${zigString(definition.context)}, .source_file = ${zigString(definition.source.file)}, .source_line = ${definition.source.line}, .applicable = ${definition.applicable === null ? "null" : definition.applicable ? "true" : "false"}, .partial = ${definition.partial}, .exposure_json = ${zigString(json(definition.exposure))}, .extended_attributes_json = ${zigString(json(definition.extendedAttributes))}, .inheritance = ${zigString(definition.inheritance)}, .inheritance_chain_json = ${zigString(json(definition.inheritanceChain))}, .type_json = ${zigString(json(definition.type ?? null))}, .type_descriptor_json = ${zigString(json(definition.typeDescriptor))}, .return_type = ${zigString(definition.returnType)}, .arguments_json = ${zigString(json(definition.arguments))}, .member_start = ${definition.memberStart}, .member_count = ${definition.memberCount}, .value_start = ${definition.valueStart}, .value_count = ${definition.valueCount}, .specification = ${zigString(definition.specification)}, .structural_status = ${zigString(definition.structuralStatus)}, .implementation_status = ${zigString(definition.implementation.status)}, .implementation_json = ${zigString(json(definition.implementation))} },`;
}

function memberRow(member) {
  return `    .{ .id = ${zigString(member.id)}, .interface_id = ${zigString(member.interfaceId)}, .interface_name = ${zigString(member.interface)}, .name = ${zigString(member.name)}, .kind = ${zigString(member.kind)}, .source_file = ${zigString(member.source.file)}, .source_line = ${member.source.line}, .applicable = ${member.applicable === null ? "null" : member.applicable ? "true" : "false"}, .static = ${member.static}, .readonly = ${member.readonly}, .required = ${member.required}, .variadic = ${member.variadic}, .type = ${zigString(member.type)}, .type_descriptor_json = ${zigString(json(member.typeDescriptor))}, .return_type = ${zigString(member.returnType)}, .default_value = ${zigString(member.default)}, .arguments_json = ${zigString(json(member.arguments))}, .extended_attributes_json = ${zigString(json(member.extendedAttributes))}, .structural_status = ${zigString(member.structuralStatus)}, .implementation_status = ${zigString(member.implementation.status)}, .implementation_json = ${zigString(json(member.implementation))} },`;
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
    `pub const implementation_status_json = ${zigString(json(descriptor.counts.implementation))};`,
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
    "    type_json: []const u8,",
    "    type_descriptor_json: []const u8,",
    "    return_type: []const u8,",
    "    arguments_json: []const u8,",
    "    member_start: usize,",
    "    member_count: usize,",
    "    value_start: usize,",
    "    value_count: usize,",
    "    specification: []const u8,",
    "    structural_status: []const u8,",
    "    implementation_status: []const u8,",
    "    implementation_json: []const u8,",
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
    "    type_descriptor_json: []const u8,",
    "    return_type: []const u8,",
    "    default_value: []const u8,",
    "    arguments_json: []const u8,",
    "    extended_attributes_json: []const u8,",
    "    structural_status: []const u8,",
    "    implementation_status: []const u8,",
    "    implementation_json: []const u8,",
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
