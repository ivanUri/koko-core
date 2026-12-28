import assert from "node:assert/strict";
import { mkdtemp, mkdir, readFile, readdir, rm, writeFile } from "node:fs/promises";
import path from "node:path";
import { tmpdir } from "node:os";
import test from "node:test";
import { generateZigStubs } from "../bindings/stubs.mjs";

test("Zig WebIDL stubs co-locate by WebRef source folder and merge partial definitions", async () => {
  const root = await mkdtemp(path.join(tmpdir(), "koko-zig-stubs-"));
  try {
    const output = path.join(root, "generated_stubs");
    const aggregate = path.join(root, "generated_stubs.zig");
    const actualPath = path.join(root, "actual.json");
    await mkdir(path.join(output, "old"), { recursive: true });
    await writeFile(path.join(output, "old", "OldStub.zig"), "// Koko generated Web API stub; status: STUB; do not hand-edit.\n");
    await writeFile(path.join(output, "handwritten.zig"), "const handwritten = true;\n");

    const inventory = {
      definitions: [
        { id: "webref/interface/Actual", kind: "interface", name: "Actual", source: { file: "dom.idl" }, members: [] },
        { id: "webref/interface/CSS", kind: "interface", name: "CSS", source: { file: "cssom.idl" }, members: [] },
        { id: "webref/interface/AudioData", kind: "interface", name: "AudioData", source: { file: "webcodecs.idl" }, members: [{ kind: "attribute", name: "duration", returnType: "unsigned long", readonly: true }, { kind: "attribute", name: "metadata", returnType: "object", readonly: true }] },
        { id: "webref/interface/AudioData/partial", kind: "interface", name: "AudioData", source: { file: "webcodecs.idl" }, members: [{ kind: "operation", name: "close", returnType: "undefined", arguments: [] }, { kind: "operation", name: "copyTo", returnType: "sequence<PlaneLayout>", arguments: [] }] },
        { id: "webref/interface/ReadableStream", kind: "interface", name: "ReadableStream", source: { file: "streams.idl" }, members: [] },
        { id: "webref/namespace/console", kind: "namespace", name: "console", source: { file: "console.idl" }, members: [{ kind: "operation", name: "gc", returnType: "Promise<undefined>", arguments: [] }] },
        { id: "webref/namespace/WebAssembly", kind: "namespace", name: "WebAssembly", source: { file: "wasm-js-api.idl" }, members: [] },
        { id: "webref/dictionary/Options", kind: "dictionary", name: "Options", source: { file: "dom.idl" }, members: [] },
      ],
    };
    const actual = {
      interfaces: [
        { name: "Actual", source: { file: "src/core/webapi/Actual.zig" } },
        { name: "Css", meta: { webidl_name: "CSS" }, qualifiedName: "CSS", source: { file: "src/core/webapi/modules/css/CSS.zig" } },
        { name: "OldStub", source: { file: "src/core/webapi/generated_stubs/old/OldStub.zig" } },
      ],
    };
    await writeFile(actualPath, `${JSON.stringify(actual)}\n`);

    const result = await generateZigStubs({ inventory, actual: actualPath, output, aggregate });
    assert.equal(result.generated, 4);

    const audio = await readFile(path.join(output, "webcodecs", "generated", "AudioData.zig"), "utf8");
    assert.match(audio, /@import\("\.\.\/\.\.\/\.\.\/\.\.\/js\/js\.zig"\)/);
    assert.match(audio, /js_name = "duration"/);
    assert.match(audio, /js_name = "close"/);
    assert.match(audio, /getObject/);
    assert.match(audio, /returnSequence/);
    const webAssembly = await readFile(path.join(output, "wasm-js-api", "generated", "WebAssembly.zig"), "utf8");
    assert.match(webAssembly, /pub const skip_global = true/);
    const namespace = await readFile(path.join(output, "console", "generated", "console.zig"), "utf8");
    assert.match(namespace, /Stub\.resolvePromiseStatic/);
    assert.match(namespace, /\.static = true, \.js_name = "gc"/);
    assert.deepEqual((await readdir(output)).sort(), ["console", "handwritten.zig", "streams", "wasm-js-api", "webcodecs"]);
    assert.equal(await readFile(path.join(output, "handwritten.zig"), "utf8"), "const handwritten = true;\n");
    await assert.rejects(readFile(path.join(output, "old", "OldStub.zig")));

    const aggregateSource = await readFile(aggregate, "utf8");
    assert.match(aggregateSource, /generated_stubs\/webcodecs\/generated\/AudioData\.zig/);
    assert.match(aggregateSource, /generated_stubs\/streams\/generated\/ReadableStream\.zig/);
    assert.doesNotMatch(aggregateSource, /generated_stubs\/old\/OldStub\.zig/);
  } finally {
    await rm(root, { recursive: true, force: true });
  }
});

test("Zig WebIDL stubs match public bridge names, not internal owner names", async () => {
  const root = await mkdtemp(path.join(tmpdir(), "koko-zig-stubs-public-name-"));
  try {
    const output = path.join(root, "generated_stubs");
    const aggregate = path.join(root, "generated_stubs.zig");
    const inventory = {
      definitions: [
        { id: "webref/interface/Font", kind: "interface", name: "Font", source: { file: "font-metrics-api-1.idl" }, members: [] },
        { id: "webref/interface/HTMLFontElement", kind: "interface", name: "HTMLFontElement", source: { file: "html.idl" }, members: [] },
      ],
    };
    const actual = {
      interfaces: [{ name: "HTMLFontElement", qualifiedName: "Font", source: { file: "src/core/webapi/modules/element/html/Font.zig" } }],
    };

    const result = await generateZigStubs({ inventory, actual, output, aggregate });
    assert.equal(result.generated, 1);
    assert.match(await readFile(path.join(output, "font-metrics-api-1", "generated", "Font.zig"), "utf8"), /pub const name = "Font"/);
    await assert.rejects(readFile(path.join(output, "html", "generated", "HTMLFontElement.zig")));
  } finally {
    await rm(root, { recursive: true, force: true });
  }
});

test("Zig WebIDL stubs do not materialize callback interfaces as globals", async () => {
  const root = await mkdtemp(path.join(tmpdir(), "koko-zig-stubs-callback-"));
  try {
    const output = path.join(root, "generated_stubs");
    const aggregate = path.join(root, "generated_stubs.zig");
    const inventory = {
      definitions: [
        {
          id: "webref/callback-interface/EventListener",
          kind: "callback-interface",
          name: "EventListener",
          source: { file: "dom.idl" },
          members: [{ kind: "operation", name: "handleEvent", returnType: "undefined", arguments: [] }],
        },
        { id: "webref/interface/NodeRange", kind: "interface", name: "NodeRange", source: { file: "dom.idl" }, members: [] },
        { id: "webref/interface/DOMThing", kind: "interface", name: "DOMThing", source: { file: "dom.idl" }, members: [] },
      ],
    };
    const actual = {
      interfaces: [{
        name: "AbstractRange",
        meta: { webidl_name: "NodeRange" },
        source: { file: "src/core/webapi/modules/dom/AbstractRange.zig" },
      }],
    };

    const result = await generateZigStubs({ inventory, actual, output, aggregate });
    assert.equal(result.generated, 1);
    assert.deepEqual(await readdir(path.join(output, "dom", "generated")), ["DOMThing.zig"]);
    const aggregateSource = await readFile(aggregate, "utf8");
    assert.doesNotMatch(aggregateSource, /EventListener/);
    assert.match(aggregateSource, /DOMThing/);
  } finally {
    await rm(root, { recursive: true, force: true });
  }
});

test("Zig WebIDL stubs materialize members from the flat manifest table", async () => {
  const root = await mkdtemp(path.join(tmpdir(), "koko-zig-stubs-flat-"));
  try {
    const output = path.join(root, "generated_stubs");
    const aggregate = path.join(root, "generated_stubs.zig");
    const inventory = {
      members: [
        { kind: "operation", name: "fetch", returnType: "Promise<BackgroundFetchRegistration>", arguments: [{ optional: false }] },
      ],
      definitions: [{
        id: "webref/interface/BackgroundFetchManager",
        kind: "interface",
        name: "BackgroundFetchManager",
        source: { file: "idlparsed/background-fetch.json" },
        exposure: { contexts: ["Window", "Worker"] },
        memberStart: 0,
        memberCount: 1,
      }],
    };

    const result = await generateZigStubs({ inventory, output, aggregate });
    assert.equal(result.generated, 1);
    const source = await readFile(path.join(output, "background-fetch", "generated", "BackgroundFetchManager.zig"), "utf8");
    assert.match(source, /js_name = "fetch"/);
    assert.match(source, /pub const member_0/);
  } finally {
    await rm(root, { recursive: true, force: true });
  }
});

test("Zig WebIDL stubs preserve special-operation bridge shape", async () => {
  const root = await mkdtemp(path.join(tmpdir(), "koko-zig-stubs-special-"));
  try {
    const output = path.join(root, "generated_stubs");
    const aggregate = path.join(root, "generated_stubs.zig");
    const inventory = {
      definitions: [{
        id: "webref/interface/CollectionLike",
        kind: "interface",
        name: "CollectionLike",
        source: { file: "collections.idl" },
        members: [
          { kind: "special-operation", name: "getter", returnType: "Value?", arguments: [{ type: "unsigned long", name: "index" }] },
          { kind: "special-operation", name: "item", returnType: "Value?", arguments: [{ type: "unsigned long", name: "index" }] },
          { kind: "special-operation", name: "getter", returnType: "DOMString?", arguments: [{ type: "DOMString", name: "name" }] },
          { kind: "special-operation", name: "setter", returnType: "undefined", arguments: [{ type: "DOMString", name: "name" }, { type: "DOMString", name: "value" }] },
          { kind: "special-operation", name: "deleter", returnType: "undefined", arguments: [{ type: "DOMString", name: "name" }] },
        ],
      }],
    };

    const result = await generateZigStubs({ inventory, output, aggregate });
    assert.equal(result.generated, 1);
    const source = await readFile(path.join(output, "collections", "generated", "CollectionLike.zig"), "utf8");
    assert.match(source, /bridge\.indexed\(Stub\.indexedGet, null/);
    assert.match(source, /bridge\.namedIndexed\(Stub\.namedGet, Stub\.namedSet, Stub\.namedDelete/);
    assert.match(source, /\.js_name = "item"/);
    assert.doesNotMatch(source, /\.js_name = "getter"/);
  } finally {
    await rm(root, { recursive: true, force: true });
  }
});
