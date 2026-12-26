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
        { id: "webref/interface/AudioData", kind: "interface", name: "AudioData", source: { file: "webcodecs.idl" }, members: [{ kind: "attribute", name: "duration", readonly: true }] },
        { id: "webref/interface/AudioData/partial", kind: "interface", name: "AudioData", source: { file: "webcodecs.idl" }, members: [{ kind: "operation", name: "close", arguments: [] }] },
        { id: "webref/interface/ReadableStream", kind: "interface", name: "ReadableStream", source: { file: "streams.idl" }, members: [] },
        { id: "webref/namespace/console", kind: "namespace", name: "console", source: { file: "console.idl" }, members: [] },
        { id: "webref/namespace/WebAssembly", kind: "namespace", name: "WebAssembly", source: { file: "wasm-js-api.idl" }, members: [] },
        { id: "webref/dictionary/Options", kind: "dictionary", name: "Options", source: { file: "dom.idl" }, members: [] },
      ],
    };
    const actual = {
      interfaces: [
        { name: "Actual", source: { file: "src/core/webapi/Actual.zig" } },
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
    const webAssembly = await readFile(path.join(output, "wasm-js-api", "generated", "WebAssembly.zig"), "utf8");
    assert.match(webAssembly, /pub const skip_global = true/);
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
