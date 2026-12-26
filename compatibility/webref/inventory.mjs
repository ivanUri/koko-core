import { createHash } from "node:crypto";
import { readdir, readFile } from "node:fs/promises";
import { basename, dirname, join, relative, resolve } from "node:path";
import { stableId } from "../lib/model.mjs";
import { resolveDefinitions } from "../webidl/resolver.mjs";

const CATEGORY_RULES = [
  ["dom", "DOM"], ["html", "HTML"], ["css", "CSS"], ["fetch", "FETCH"],
  ["stream", "STREAMS"], ["worker", "WORKERS"], ["event", "EVENTS"],
  ["canvas", "CANVAS"], ["audio", "WEB_AUDIO"], ["rtc", "WEBRTC"],
  ["media", "MEDIA"], ["storage", "STORAGE"], ["crypto", "CRYPTO"],
  ["gpu", "WEBGPU"], ["webgl", "WEBGL"],
];

function categoryFor(shortname, spec) {
  const value = `${shortname} ${spec?.title ?? ""}`.toLowerCase();
  return CATEGORY_RULES.find(([needle]) => value.includes(needle))?.[1] ?? "OTHER";
}
function stringifyType(type) {
  if (!type) return null;
  if (typeof type === "string") return type;
  const values = Array.isArray(type.idlType) ? type.idlType : [type.idlType];
  const inner = values.filter(Boolean).map(stringifyType);
  let result;
  if (type.union) result = `(${inner.join(" or ")})`;
  else if (type.generic) result = `${type.generic}<${inner.join(", ")}>`;
  else result = inner[0] ?? "";
  return `${result}${type.nullable ? "?" : ""}`;
}

function stringifyDefault(value) {
  if (value == null) return null;
  if (typeof value !== "object") return String(value);
  if (value.type === "dictionary") return "{}";
  if (value.type === "null") return "null";
  if (value.type === "string") return JSON.stringify(value.value ?? "");
  if (value.type === "number" || value.type === "boolean" || value.type === "bigint") return String(value.value);
  if (value.value != null) return String(value.value);
  return value.type ?? JSON.stringify(value);
}

function rhsValue(rhs) {
  if (!rhs) return null;
  if (Array.isArray(rhs.value)) return rhs.value.map((item) => item?.value ?? String(item));
  return rhs.value?.value ?? rhs.value ?? null;
}

function extendedAttributes(attrs = []) {
  return attrs.map((attr) => ({
    name: attr.name,
    ...(attr.rhs ? {
      value: rhsValue(attr.rhs),
      ...(attr.rhs.type === "identifier-list" ? { values: rhsValue(attr.rhs) } : {}),
    } : {}),
    ...(attr.arguments?.length ? { arguments: attr.arguments.map((arg) => stringifyDefault(arg)).join(", ") } : {}),
  }));
}

function sourceRef(file, spec, href = null) {
  return {
    file,
    spec: spec.shortname,
    title: spec.title ?? null,
    url: spec.url ?? null,
    ...(href ? { href } : {}),
  };
}

function normalizeArgument(argument) {
  return {
    name: argument.name ?? null,
    type: stringifyType(argument.idlType),
    extendedAttributes: extendedAttributes(argument.extAttrs),
    optional: Boolean(argument.optional),
    variadic: Boolean(argument.variadic),
    default: stringifyDefault(argument.default),
  };
}

function normalizeMember(member) {
  const attrs = extendedAttributes(member.extAttrs);
  const base = {
    extendedAttributes: attrs,
    ...(member.href ? { href: member.href } : {}),
    ...(member.special ? { special: member.special } : {}),
  };
  if (member.type === "constructor") {
    return { ...base, kind: "constructor", name: "constructor", arguments: (member.arguments ?? []).map(normalizeArgument) };
  }
  if (member.type === "attribute") {
    return {
      ...base, kind: "attribute", name: member.name,
      type: stringifyType(member.idlType), readonly: Boolean(member.readonly),
      static: member.special === "static",
    };
  }
  if (member.type === "operation") {
    return {
      ...base,
      kind: member.special && ["getter", "setter", "deleter"].includes(member.special) ? "special-operation" : "operation",
      name: member.name || (member.special || "operation"),
      returnType: stringifyType(member.idlType),
      arguments: (member.arguments ?? []).map(normalizeArgument),
      static: member.special === "static",
      ...(member.special && member.special !== "static" ? { modifiers: [member.special] } : {}),
    };
  }
  if (member.type === "const") {
    return { ...base, kind: "constant", name: member.name, type: stringifyType(member.idlType), value: stringifyDefault(member.value) };
  }
  if (member.type === "field") {
    return {
      ...base, kind: "dictionary-member", name: member.name, type: stringifyType(member.idlType),
      required: Boolean(member.required), default: stringifyDefault(member.default),
    };
  }
  if (["iterable", "async_iterable", "maplike", "setlike"].includes(member.type)) {
    return {
      ...base, kind: member.type === "async_iterable" ? "async-iterable" : member.type,
      name: member.type, type: (member.idlType ?? []).map(stringifyType).join(", "),
      arguments: (member.arguments ?? []).map(normalizeArgument), readonly: Boolean(member.readonly),
    };
  }
  // A few WebRef parser records are emitted without a `field` type even
  // though their raw IDL is an unambiguous dictionary member. Preserve the
  // declaration instead of leaking an `unknown` member into the structural
  // graph.
  if ((!member.type || member.type === "unknown") && typeof member.raw === "string") {
    const field = member.raw.trim().match(/^(.+?)([A-Za-z_][A-Za-z0-9_]*)\s*(?:=(.*))?$/);
    if (field) {
      return {
        ...base,
        kind: "dictionary-member",
        name: field[2],
        type: field[1].trim(),
        required: Boolean(member.required),
        default: field[3]?.trim() ?? null,
      };
    }
  }
  return { ...base, kind: member.type ?? "unknown", name: member.name ?? member.type ?? null, type: stringifyType(member.idlType) };
}

export function normalizePinnedInventory(inventory) {
  if (!inventory || !Array.isArray(inventory.members)) return inventory;
  const members = inventory.members.map((member) => {
    if (member.kind !== "unknown" || typeof member.raw !== "string") return member;
    const field = member.raw.trim().match(/^(.+?)([A-Za-z_][A-Za-z0-9_]*)\s*(?:=(.*))?$/);
    if (!field) return member;
    return {
      ...member,
      kind: "dictionary-member",
      name: field[2],
      type: field[1].trim(),
      required: Boolean(member.required),
      default: field[3]?.trim() ?? null,
    };
  });
  return { ...inventory, members };
}

function normalizeDefinition(definition, file, spec) {
  const kind = {
    "interface mixin": "interface-mixin",
    "callback interface": "callback-interface",
  }[definition.type] ?? definition.type;
  const members = (definition.members ?? []).map((member) => ({
    ...normalizeMember(member),
    source: sourceRef(file, spec, member.href ?? null),
  }));
  const output = {
    kind,
    name: definition.name,
    partial: Boolean(definition.partial),
    inherited: definition.inheritance ?? null,
    members,
    extendedAttributes: extendedAttributes(definition.extAttrs),
    source: sourceRef(file, spec, definition.href ?? null),
  };
  if (definition.type === "enum") output.values = definition.values ?? [];
  if (definition.type === "typedef") output.type = stringifyType(definition.idlType);
  if (definition.type === "callback") {
    output.returnType = stringifyType(definition.idlType);
    output.arguments = (definition.arguments ?? []).map(normalizeArgument);
  }
  return output;
}

function dataRoot(root) {
  const absolute = resolve(root);
  return basename(absolute) === "ed" ? absolute : join(absolute, "ed");
}

async function jsonFiles(directory) {
  try {
    return (await readdir(directory, { withFileTypes: true }))
    .filter((entry) => entry.isFile() && entry.name.endsWith(".json"))
    .map((entry) => join(directory, entry.name))
    .sort();
  } catch (error) {
    if (error.code === "ENOENT") return [];
    throw error;
  }
}

async function fileDataset(ed, name, extension = null) {
  const directory = join(ed, name);
  const files = extension ? (await readdir(directory, { withFileTypes: true }).catch((error) => {
    if (error.code === "ENOENT") return [];
    throw error;
  })).filter((entry) => entry.isFile() && entry.name.endsWith(extension)).map((entry) => join(directory, entry.name)).sort() : await jsonFiles(directory);
  const hash = createHash("sha256");
  for (const file of files) {
    const raw = await readFile(file);
    hash.update(relative(ed, file).split("\\").join("/") + "\0");
    hash.update(raw);
    hash.update("\0");
  }
  return { files, contentHash: `sha256:${hash.digest("hex")}` };
}

function compactCssDocument(document, sourceFile, spec) {
  const compact = (items = []) => items.map((item) => ({
    name: item.name ?? null,
    href: item.href ?? null,
    ...(item.value != null ? { value: item.value } : {}),
    ...(item.initial != null ? { initial: item.initial } : {}),
    ...(item.appliesTo != null ? { appliesTo: item.appliesTo } : {}),
    ...(item.inherited != null ? { inherited: item.inherited } : {}),
    ...(item.styleDeclaration ? { styleDeclaration: item.styleDeclaration } : {}),
  }));
  return {
    source: sourceRef(sourceFile, spec),
    properties: compact(document.properties),
    atrules: compact(document.atrules),
    selectors: compact(document.selectors),
    values: compact(document.values),
  };
}

function compactElementsDocument(document, sourceFile, spec) {
  return {
    source: sourceRef(sourceFile, spec),
    elements: (document.elements ?? []).map((element) => ({
      name: element.name ?? null, interface: element.interface ?? null, href: element.href ?? null,
    })),
  };
}

function specMap(index) {
  return new Map((index.results ?? []).map((entry) => [entry.shortname, {
    shortname: entry.shortname,
    title: entry.title ?? entry.series?.title ?? entry.shortname,
    url: entry.url ?? entry.nightly?.url ?? null,
  }]));
}

function inferredSpec(shortname, specs) {
  return specs.get(shortname) ?? { shortname, title: shortname, url: null };
}

export async function buildWebRefInventory({ root, source = "webref", context = "Window" }) {
  const ed = dataRoot(root);
  const parsedRoot = join(ed, "idlparsed");
  const indexRaw = await readFile(join(ed, "index.json"), "utf8");
  const index = JSON.parse(indexRaw);
  const specs = specMap(index);
  const files = await jsonFiles(parsedRoot);
  if (!files.length) throw new Error(`No WebRef idlparsed JSON files found at ${parsedRoot}`);
  const definitions = [];
  const includes = [];
  const hash = createHash("sha256");
  for (const file of files) {
    const shortname = basename(file, ".json");
    const raw = await readFile(file);
    hash.update(relative(ed, file).split("\\").join("/") + "\0");
    hash.update(raw);
    hash.update("\0");
    const document = JSON.parse(raw);
    const inferred = inferredSpec(shortname, specs);
    const spec = {
      ...inferred,
      title: document.spec?.title ?? inferred.title,
      url: document.spec?.url ?? inferred.url,
    };
    const parsed = document.idlparsed ?? {};
    const sourceFile = relative(ed, file).split("\\").join("/");
    for (const definition of Object.values(parsed.idlNames ?? {})) definitions.push(normalizeDefinition(definition, sourceFile, spec));
    for (const group of Object.values(parsed.idlExtendedNames ?? {})) {
      for (const definition of group) {
        if (definition.type === "includes") {
          includes.push({ target: definition.target, mixin: definition.includes, source: sourceRef(sourceFile, spec, definition.href ?? null) });
        } else definitions.push(normalizeDefinition(definition, sourceFile, spec));
      }
    }
  }
  const exposedByContext = new Map();
  for (const file of files) {
    const document = JSON.parse(await readFile(file, "utf8"));
    for (const [realm, names] of Object.entries(document.idlparsed?.exposed ?? {})) {
      for (const name of names) {
        const contexts = exposedByContext.get(name) ?? new Set();
        contexts.add(realm);
        exposedByContext.set(name, contexts);
      }
    }
  }
  for (const definition of definitions) {
    if (!definition.extendedAttributes.some((attr) => attr.name === "Exposed") && exposedByContext.has(definition.name)) {
      const values = [...exposedByContext.get(definition.name)].sort();
      definition.extendedAttributes.push({ name: "Exposed", values, value: values.length === 1 ? values[0] : values });
    }
  }
  const resolved = resolveDefinitions({ definitions: definitions.map((definition) => ({
    ...definition,
    id: stableId([source, definition.kind, definition.name]),
    category: categoryFor(definition.source.spec, specs.get(definition.source.spec)),
    context,
    source: definition.source,
  })), includes, source, context });
  const eventsPath = join(ed, "events.json");
  const eventsRaw = await readFile(eventsPath, "utf8").catch((error) => {
    if (error.code === "ENOENT") return "[]";
    throw error;
  });
  const events = JSON.parse(eventsRaw);
  const [idl, idlnames, idlnamesparsed, cssDataset, elementsDataset] = await Promise.all([
    fileDataset(ed, "idl", ".idl"),
    fileDataset(ed, "idlnames", ".idl"),
    fileDataset(ed, "idlnamesparsed"),
    fileDataset(ed, "css"),
    fileDataset(ed, "elements"),
  ]);
  const css = await Promise.all(cssDataset.files.map(async (file) => {
    const shortname = basename(file, ".json");
    const document = JSON.parse(await readFile(file, "utf8"));
    const inferred = inferredSpec(shortname, specs);
    return compactCssDocument(document, relative(ed, file).split("\\").join("/"), { ...inferred, title: document.spec?.title ?? inferred.title, url: document.spec?.url ?? inferred.url });
  }));
  const elements = await Promise.all(elementsDataset.files.map(async (file) => {
    const shortname = basename(file, ".json");
    const document = JSON.parse(await readFile(file, "utf8"));
    const inferred = inferredSpec(shortname, specs);
    return compactElementsDocument(document, relative(ed, file).split("\\").join("/"), { ...inferred, title: document.spec?.title ?? inferred.title, url: document.spec?.url ?? inferred.url });
  }));
  const idlparsedContentHash = `sha256:${hash.digest("hex")}`;
  const eventsContentHash = `sha256:${createHash("sha256").update(eventsRaw).digest("hex")}`;
  const contentHash = `sha256:${createHash("sha256").update([
    indexRaw, idl.contentHash, idlparsedContentHash, idlnames.contentHash,
    idlnamesparsed.contentHash, cssDataset.contentHash, elementsDataset.contentHash, eventsContentHash,
  ].join("\0")).digest("hex")}`;
  return {
    schemaVersion: 6,
    kind: "webref-curated-inventory",
    source,
    context,
    root: relative(process.cwd(), ed),
    contentHash,
    files: files.map((file) => relative(ed, file).split("\\").join("/")).sort(),
    specifications: [...specs.values()].sort((a, b) => a.shortname.localeCompare(b.shortname)),
    events: events.slice().sort((a, b) => `${a.type}/${a.interface}/${a.href}`.localeCompare(`${b.type}/${b.interface}/${b.href}`)),
    css,
    elements,
    dataSources: {
      idl: { files: idl.files.length, contentHash: idl.contentHash },
      idlparsed: { files: files.length, contentHash: idlparsedContentHash },
      idlnames: { files: idlnames.files.length, contentHash: idlnames.contentHash },
      idlnamesparsed: { files: idlnamesparsed.files.length, contentHash: idlnamesparsed.contentHash },
      css: { files: cssDataset.files.length, contentHash: cssDataset.contentHash },
      elements: { files: elementsDataset.files.length, contentHash: elementsDataset.contentHash },
      events: { files: events.length ? 1 : 0, entries: events.length, contentHash: eventsContentHash },
    },
    webref: { indexDate: index.date ?? null, crawler: index.crawler ?? null, options: index.options ?? null },
    ...resolved,
    includes: includes.sort((a, b) => `${a.target}/${a.mixin}/${a.source.spec}`.localeCompare(`${b.target}/${b.mixin}/${b.source.spec}`)),
  };
}
