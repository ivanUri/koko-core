#!/usr/bin/env node
// Generate Event subclasses that only carry data: a constructor taking an init
// dictionary and readonly attributes that return it. Nothing here makes a
// feature fire these events. Rerunning rewrites the generated files and the
// marked regions.
import { promises as fs } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { buildWebIDLInventory } from "../webidl/inventory.mjs";

const root = fileURLToPath(new URL("../../", import.meta.url));
const at = (...parts) => path.join(root, ...parts);
const folder = "src/core/webapi/modules/event/data";

// Shipped by desktop Chrome. Experimental, mobile-only and other-engine events
// stay out: exposing them would be observable.
const wanted = [
  "AnimationPlaybackEvent", "AudioProcessingEvent", "BlobEvent", "CapturedMouseEvent",
  "CharacterBoundsUpdateEvent", "ClipboardChangeEvent", "ClipboardEvent", "CommandEvent",
  "ContentVisibilityAutoStateChangeEvent", "DeviceChangeEvent", "DocumentPictureInPictureEvent",
  "FontFaceSetLoadEvent", "GPUUncapturedErrorEvent", "GamepadEvent", "HIDConnectionEvent",
  "HIDInputReportEvent", "IDBVersionChangeEvent", "MIDIConnectionEvent", "MIDIMessageEvent",
  "MediaEncryptedEvent", "MediaKeyMessageEvent", "MediaQueryListEvent", "MediaStreamTrackEvent",
  "PageRevealEvent", "PageSwapEvent", "PictureInPictureEvent", "PresentationConnectionAvailableEvent",
  "PresentationConnectionCloseEvent", "RTCDTMFToneChangeEvent", "RTCDataChannelEvent", "RTCErrorEvent",
  "RTCPeerConnectionIceErrorEvent", "RTCTrackEvent", "SecurityPolicyViolationEvent", "SensorErrorEvent",
  "SnapEvent", "SpeechRecognitionErrorEvent", "SpeechRecognitionEvent", "SpeechSynthesisEvent",
  "TaskPriorityChangeEvent", "TextUpdateEvent", "TrackEvent", "TransitionEvent", "USBConnectionEvent",
  "WebGLContextEvent", "WindowControlsOverlayGeometryChangeEvent", "XRInputSourceEvent",
  "XRInputSourcesChangeEvent", "XRLayerEvent", "XRReferenceSpaceEvent", "XRSessionEvent",
];

const idl = await buildWebIDLInventory({ root: at("compatibility/upstream/webref/ed/idl"), source: "webref", exclude: ["DOM-Style.idl"] });
const definitions = idl.definitions;
const membersOf = (name) => idl.members.filter((member) => member.interface === name);
const enums = new Set(definitions.filter((d) => d.kind === "enum").map((d) => d.name));

const integers = { "byte": "i8", "octet": "u8", "short": "i16", "unsigned short": "u16", "long": "i32", "unsigned long": "u32", "long long": "i64", "unsigned long long": "u64" };
const floats = new Set(["double", "float", "unrestricted double", "unrestricted float", "DOMHighResTimeStamp"]);

// How one IDL type is stored. Interfaces, sequences, unions and any are kept as
// the JavaScript value the page passed in, without a brand check.
function shape(idlType) {
  const nullable = idlType.endsWith("?");
  const type = idlType.replace(/^\[[^\]]*\]/, "").replace(/\?$/, "");
  if (type === "boolean") return { zig: "bool", nullable, kind: "boolean" };
  if (integers[type]) return { zig: integers[type], nullable, kind: "number" };
  if (floats.has(type)) return { zig: "f64", nullable, kind: "number" };
  if (["DOMString", "USVString", "CSSOMString", "ByteString"].includes(type) || enums.has(type)) return { zig: "[]const u8", nullable, kind: "string" };
  return { zig: "js.Value.Temp", nullable: true, kind: "value" };
}

function dictionaryMembers(name) {
  const own = membersOf(name).filter((member) => member.kind === "dictionary-member");
  const parent = definitions.find((d) => d.kind === "dictionary" && d.name === name && (d.inherited ?? d.inheritance));
  const base = parent ? parent.inherited ?? parent.inheritance : null;
  return base && base !== "EventInit" ? [...dictionaryMembers(base), ...own] : own;
}

const snake = (name) => name.replace(/([a-z0-9])([A-Z])/g, "$1_$2").replace(/([A-Z]+)([A-Z][a-z])/g, "$1_$2").toLowerCase();
const reserved = new Set("addrspace align allowzero and anyframe anytype asm async await bool break callconv catch comptime const continue defer else enum errdefer error export extern false fn for if inline noalias noinline nosuspend null opaque or orelse packed pub resume return linksection struct suspend switch test threadlocal true try type undefined union unreachable usingnamespace var void volatile while".split(" "));
const decl = (name) => reserved.has(name) ? `@"${name}"` : name;

function describe(name) {
  const members = membersOf(name);
  const constructor = members.find((member) => member.kind === "constructor");
  const attributes = members.filter((member) => member.kind === "attribute");
  if (!constructor || members.some((m) => !["constructor", "constant"].includes(m.kind) && !(m.kind === "attribute" && m.readonly))) return "unsupported members";
  const dictionaryName = String(constructor.arguments?.[1]?.type ?? "").replace(/\?$/, "");
  const init = new Map(dictionaryMembers(dictionaryName).map((member) => [member.name, member]));
  const fields = [];
  for (const attribute of attributes) {
    const source = init.get(attribute.name);
    if (!source) return "attribute without an init member: " + attribute.name;
    const stored = shape(String(attribute.type));
    const required = !!source.required || (source.modifiers ?? []).includes("required");
    let fallback = source.default === null || source.default === undefined ? null : String(source.default);
    if (stored.kind === "value" || fallback === "null") fallback = null;
    // Without a default the member is absent, so it can only be stored as null.
    if (!required && fallback === null) stored.nullable = true;
    fields.push({ name: attribute.name, required, fallback, ...stored });
  }
  const exposed = definitions.find((d) => d.kind === "interface" && d.name === name && d.exposure?.contexts?.length)?.exposure;
  return { name, fields, contexts: exposed?.contexts ?? ["Window"] };
}

function render({ name, fields }) {
  const values = fields.filter((f) => f.kind === "value");
  const required = fields.some((f) => f.required);
  const type = (f) => (f.nullable ? "?" : "") + f.zig;
  const option = (f) => {
    // A required member has no default; a required object still has to be optional to Zig.
    if (f.required) return `    ${decl(f.name)}: ${f.kind === "value" ? "js.Value.Temp" : type(f)},`;
    const fallback = f.fallback ?? "null";
    return `    ${decl(f.name)}: ${type(f)} = ${fallback},`;
  };
  const store = (f) => {
    const read = "opts." + decl(f.name);
    if (f.kind !== "string") return `        ._${snake(f.name)} = ${read},`;
    return f.nullable
      ? `        ._${snake(f.name)} = if (${read}) |text| try arena.dupe(u8, text) else null,`
      : `        ._${snake(f.name)} = try arena.dupe(u8, ${read}),`;
  };
  const getter = (f) => "get" + f.name[0].toUpperCase() + f.name.slice(1);
  const lines = [
    "// Generated by compatibility/bindings/events.mjs from the pinned WebIDL; do not hand-edit.",
    "// Data only: no Core feature dispatches this event yet.",
    'const js = @import("../../../../js/js.zig");',
    'const Page = @import("../../../../browser/Page.zig");',
    'const Event = @import("../Event.zig");',
    'const String = @import("../../../../../support/string.zig").String;',
    "",
    `const ${name} = @This();`,
    "",
    "_proto: *Event,",
    ...fields.map((f) => `_${snake(f.name)}: ${type(f)},`),
    "",
    `const Options = Event.inheritOptions(${name}, struct {`,
    ...fields.map(option),
    "});",
    "",
    `pub fn init(typ: []const u8, opts_: ${required ? "" : "?"}Options, page: *Page) !*${name} {`,
    `    const arena = try page.getArena(.tiny, "${name}");`,
    "    errdefer page.releaseArena(arena);",
    required ? "    const opts = opts_;" : "    const opts = opts_ orelse Options{};",
    "    const type_string = try String.init(arena, typ, .{});",
    `    const event = try page.factory.event(arena, type_string, ${name}{`,
    "        ._proto = undefined,",
    ...fields.map(store),
    "    });",
    "    Event.populatePrototypes(event, opts, false);",
    "    return event;",
    "}",
    "",
  ];
  if (values.length) lines.push(
    `pub fn deinit(self: *${name}, page: *Page) void {`,
    ...values.map((f) => f.nullable ? `    if (self._${snake(f.name)}) |value| value.release();` : `    self._${snake(f.name)}.release();`),
    "    self._proto.deinit(page);",
    "}",
    "",
    `pub fn releaseRef(self: *${name}, page: *Page) void {`,
    "    self._proto._rc.release(self, page);",
    "}",
    "",
    `pub fn acquireRef(self: *${name}) void {`,
    "    self._proto.acquireRef();",
    "}",
    "",
  );
  lines.push(
    `pub fn asEvent(self: *${name}) *Event {`,
    "    return self._proto;",
    "}",
    "",
    ...fields.flatMap((f) => [`pub fn ${getter(f)}(self: *const ${name}) ${type(f)} {`, `    return self._${snake(f.name)};`, "}", ""]),
    "pub const JsApi = struct {",
    `    pub const bridge = js.Bridge(${name});`,
    "    pub const Meta = struct {",
    `        pub const name = "${name}";`,
    "        pub const prototype_chain = bridge.prototypeChain();",
    "        pub var class_id: bridge.ClassId = undefined;",
    "    };",
    `    pub const constructor = bridge.constructor(${name}.init, .{ .length = ${required ? 2 : 1} });`,
    ...fields.map((f) => `    pub const ${decl(f.name)} = bridge.accessor(${name}.${getter(f)}, null, .{});`),
    "};",
    "",
  );
  return lines.join("\n");
}

async function edit(file, change) {
  const source = await fs.readFile(at(file), "utf8");
  const newline = source.includes("\r\n") ? "\r\n" : "\n";
  await fs.writeFile(at(file), change(source.replace(/\r\n/g, "\n")).replace(/\n/g, newline));
}

// Replace the marked region, or create it in front of the anchor line.
function region(source, id, indent, rows, anchor) {
  const begin = `${indent}// BEGIN generated events: ${id}`;
  const end = `${indent}// END generated events: ${id}`;
  const block = [begin, ...rows.map((row) => indent + row), end].join("\n") + "\n";
  const start = source.indexOf(begin);
  if (start >= 0) return source.slice(0, start) + block + source.slice(source.indexOf(end) + end.length + 1);
  const where = anchor(source);
  if (where < 0) throw new Error("No anchor for region " + id);
  return source.slice(0, where) + block + source.slice(where);
}

const events = [];
const skipped = [];
for (const name of wanted) {
  const found = describe(name);
  if (typeof found === "string") skipped.push(name + ": " + found);
  else events.push(found);
}

await fs.mkdir(at(folder), { recursive: true });
for (const event of events) await fs.writeFile(at(folder, event.name + ".zig"), render(event));

await edit("src/core/webapi/modules/event/Event.zig", (source) => {
  const fields = events.map((e) => `${snake(e.name)}: *@import("data/${e.name}.zig"),`);
  const arms = events.map((e) => `.${snake(e.name)} => |e| return if (T == @import("data/${e.name}.zig")) e else null,`);
  source = region(source, "types", "    ", fields, (s) => s.indexOf("\n};", s.indexOf("pub const Type = union(enum) {")) + 1);
  return region(source, "casts", "        ", arms, (s) => s.indexOf("        .ui_event => |e| {"));
});

// Register each class in the contexts the IDL exposes it to. Service workers
// and worklets have no handwritten list, so their placeholders stay.
const lists = [
  { context: "page", list: "PageTypes", exposed: ["Window"] },
  { context: "dedicated_worker", list: "WorkerTypes", exposed: ["Worker", "DedicatedWorker", "*"] },
  { context: "shared_worker", list: "SharedWorkerTypes", exposed: ["Worker", "SharedWorker", "*"] },
];
const stubs = new Set();
for (const { context, list, exposed } of lists) {
  const selected = events.filter((e) => e.contexts.some((c) => exposed.includes(c)));
  const names = new Set(selected.map((e) => e.name));
  await edit("src/core/webapi/catalog.zig", (source) => region(source, context, "    ",
    selected.map((e) => `@import("./modules/event/data/${e.name}.zig"),`),
    (s) => s.indexOf("\n};", s.indexOf(`pub const ${list} = &.{`)) + 1));
  // A real class replaces its placeholder in this context.
  await edit(`src/core/webapi/generated/${context}.zig`, (source) => source.split("\n").filter((line) => {
    const imported = line.match(/^const (\S+) = @import\("(.+)"\);$/);
    if (imported && names.has(imported[1])) {
      stubs.add(path.posix.join("src/core/webapi/generated", imported[2]));
      return false;
    }
    const listed = line.match(/^\s+(\w+),$/);
    return !listed || !names.has(listed[1]);
  }).join("\n"));
}
// Delete a placeholder only when no context still imports it.
const kept = (await Promise.all(["service_worker", "worklet", "dedicated_worker", "shared_worker", "page"]
  .map((context) => fs.readFile(at(`src/core/webapi/generated/${context}.zig`), "utf8")))).join("\n");
for (const stub of stubs) {
  if (kept.includes(path.posix.relative("src/core/webapi/generated", stub))) stubs.delete(stub);
  else await fs.rm(at(stub), { force: true });
}

const cases = events.map((event) => {
  const init = {};
  for (const [index, field] of event.fields.entries()) {
    init[field.name] = field.kind === "boolean" ? true : field.kind === "number" ? index + 1 : field.kind === "string" ? "v" + index : { marker: index };
  }
  return [event.name, init];
});
await fs.writeFile(at("src/browser/tests/generated_events.html"), `<!DOCTYPE html>
<!-- Generated by compatibility/bindings/events.mjs; do not edit. -->
<script id="generated_events">
  const testing = {
    assertOk() { return failures.length === 0; },
    printTimeoutState() { console.log(failures.join('; ')); },
    expectEqual(expected, actual) {
      if (expected !== actual) throw new Error('expected ' + String(expected) + ', got ' + String(actual));
    },
  };
  const cases = [
${cases.map((row) => "    " + JSON.stringify(row)).join(",\n")}
  ];
  const failures = [];
  for (const [name, init] of cases) {
    try {
      const Type = window[name];
      const event = new Type('probe', { bubbles: true, ...init });
      if (!(event instanceof Type) || !(event instanceof Event)) failures.push(name + ': wrong prototype');
      if (event.type !== 'probe' || event.bubbles !== true) failures.push(name + ': base fields');
      for (const [member, value] of Object.entries(init)) {
        if (event[member] !== value) failures.push(name + '.' + member + ': ' + String(event[member]));
      }
      let received;
      const target = new EventTarget();
      target.addEventListener('probe', (e) => { received = e; });
      target.dispatchEvent(event);
      if (received !== event) failures.push(name + ': lost identity on dispatch');
    } catch (error) {
      failures.push(name + ': ' + error);
    }
  }
  testing.expectEqual('', failures.join('; '));
</script>
`);

const ledgerPath = at("compatibility/bindings/fill-status.json");
const ledger = JSON.parse(await fs.readFile(ledgerPath, "utf8"));
for (const event of events) ledger[event.name] ??= { kind: "event", file: `${folder}/${event.name}.zig`, status: "unverified" };
await fs.writeFile(ledgerPath, JSON.stringify(Object.fromEntries(Object.entries(ledger).sort(([a], [b]) => a.localeCompare(b))), null, 1) + "\n");

console.log(`[events] ${events.length} classes, ${events.reduce((n, e) => n + e.fields.length, 0)} attributes, ${stubs.size} stubs removed; skipped ${skipped.length}`);
if (skipped.length) console.log(skipped.join("\n"));
