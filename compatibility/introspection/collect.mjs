import { mkdir } from "node:fs/promises";
import { resolve } from "node:path";
import { createAdapterFactories, detectChrome } from "../../bench/adapters/index.mjs";
import { parseArgs, required } from "../lib/io.mjs";
import { writeJson } from "../lib/io.mjs";
import { collectSurface } from "./surface.mjs";
import { createServer } from "node:http";
import { once } from "node:events";
import { readJson } from "../lib/io.mjs";
import { buildMemberPlan, collectMembers, collectBehavior, fixtureHtml } from "./members.mjs";

const { options } = parseArgs(process.argv.slice(2));
const engines = String(options.engines ?? "chromium-cdp,koko-cdp").split(",").filter(Boolean);
const globals = String(options.globals ?? "Window,Document,Navigator,Element,Event,URL,fetch,ReadableStream").split(",").filter(Boolean);
const output = required(options, "output");
const projectRoot = resolve(options.root ?? process.cwd());
const factories = createAdapterFactories(engines, {
  projectRoot,
  chromeBin: detectChrome(options["chrome-bin"]),
  kokoBin: options["koko-bin"] ?? resolve(projectRoot, "zig-out/bin/koko"),
  timeoutMs: Number(options.timeout ?? 30_000),
});
const plan = options.inventory ? buildMemberPlan(await readJson(options.inventory)) : null;
const timeout = Number(options.timeout ?? 30_000);
if (!Number.isSafeInteger(timeout) || timeout <= 0) throw new Error("Invalid timeout");
const result = { schemaVersion: plan ? 2 : 1, kind: "runtime-surface", generatedAt: new Date().toISOString(), engines: {} };
const fixture = plan ? createServer((req, res) => {
  if (req.url !== "/fixture") { res.writeHead(404).end(); return; }
  res.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" });
  res.end(fixtureHtml);
}) : null;
try {
  if (fixture) {
    fixture.listen(0, "127.0.0.1");
    await once(fixture, "listening");
    result.fixture = "loopback-http-document-v1";
  }
  for (const factory of factories) {
    const adapter = factory.create();
    try {
      await adapter.launch();
      const session = await adapter.newSession();
      try {
        if (fixture) await session.navigate("http://127.0.0.1:" + fixture.address().port + "/fixture", { waitUntil: "load", timeoutMs: timeout });
        const evaluate = expression => session.evaluate(expression, timeout);
        const record = { label: factory.label, browserVersion: adapter.browserVersion ?? adapter.version, surface: await collectSurface(evaluate, { globals }) };
        if (plan) {
          record.members = await collectMembers(evaluate, plan);
          record.behavior = await collectBehavior(evaluate);
        }
        result.engines[factory.id] = record;
      } finally { await session.close(); }
    } finally { await adapter.close(); }
  }
} finally {
  if (fixture) {
    fixture.closeAllConnections();
    if (fixture.listening) await new Promise(done => fixture.close(done));
  }
}
await mkdir(resolve(output, ".."), { recursive: true });
await writeJson(output, result);
