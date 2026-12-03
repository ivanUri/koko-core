#!/usr/bin/env node
import { createServer } from "node:http";
import { spawn } from "node:child_process";
import { mkdtemp, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import { once } from "node:events";

const [binary, ...extra] = process.argv.slice(2);
if (!binary || extra.length) throw new Error("Usage: engine-smoke.mjs BINARY");
const profile = await mkdtemp(join(tmpdir(), "koko-engine-smoke-"));
let requests = 0;
const server = createServer((req, res) => {
  if (req.url !== "/fixture") {
    res.writeHead(404).end();
    return;
  }
  requests++;
  res.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" });
  res.end('<!doctype html><html><head><title>Koko engine fixture</title></head><body>engine-embedder-marker<script>document.body.dataset.ready="yes"</script></body></html>');
});
let child;
let timer;
try {
  server.listen(0, "127.0.0.1");
  await once(server, "listening");
  const url = "http://127.0.0.1:" + server.address().port + "/fixture";
  child = spawn(resolve(binary), [url, profile], {
    env: { ...process.env, KOKO_DISABLE_TELEMETRY: "true" },
    stdio: ["ignore", "inherit", "pipe"],
  });
  let output = "";
  child.stderr.on("data", chunk => {
    process.stderr.write(chunk);
    output = (output + chunk.toString()).slice(-65536);
  });
  let timedOut = false;
  timer = setTimeout(() => {
    timedOut = true;
    child.kill("SIGKILL");
  }, 60000);
  const [code, signal] = await once(child, "close");
  if (timedOut || code !== 0 || signal || !output.includes("KOKO_ENGINE_SMOKE_PASS") || requests === 0)
    throw new Error("Engine smoke failed: code=" + code + ", signal=" + signal + ", timedOut=" + timedOut + ", fixture requests=" + requests);
  console.log("[engine-smoke] PASS: HTTP, script, DOM, navigation, stale handle");
} finally {
  clearTimeout(timer);
  if (child && child.exitCode === null && child.signalCode === null) child.kill("SIGKILL");
  server.closeAllConnections();
  if (server.listening) await new Promise(done => server.close(done));
  await rm(profile, { recursive: true, force: true });
}
