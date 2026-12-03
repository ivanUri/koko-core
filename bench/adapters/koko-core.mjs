import { existsSync } from "node:fs";
import { spawn, execFile } from "node:child_process";
import { resolve } from "node:path";
import { processTreeSnapshot } from "../common/process-tree.mjs";
import {
  removeTemporaryDirectory,
  temporaryDirectory,
} from "../common/process.mjs";

function stripMarkup(value) {
  return value
    .replace(/<!--[\s\S]*?-->/g, " ")
    .replace(/<script\b[\s\S]*?<\/script\s*>/gi, " ")
    .replace(/<style\b[\s\S]*?<\/style\s*>/gi, " ")
    .replace(/<[^>]+>/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}

function matchCount(html, pattern) {
  return html.match(pattern)?.length ?? 0;
}

function documentState(html, url) {
  const title = html.match(/<title\b[^>]*>([\s\S]*?)<\/title\s*>/i)?.[1] ?? "";
  const text = stripMarkup(html);
  return {
    finalUrl: null,
    requestedUrl: url,
    stateSource: "serialized-html-approximation",
    title: stripMarkup(title),
    html,
    textChars: text.length,
    visibleText: text.slice(0, 4000),
    elementCount: matchCount(html, /<[a-z][a-z0-9:-]*(?:\s|\/?>)/gi),
    imageCount: matchCount(html, /<img\b/gi),
    linkCount: matchCount(html, /<a\b/gi),
  };
}

function runFetch(binary, args, { cwd, timeoutMs, sampleOnTimeout = false, sampleMs = 100 }) {
  return new Promise((resolveResult, rejectResult) => {
    const child = spawn(binary, args, {
      cwd,
      stdio: ["ignore", "pipe", "pipe"],
      detached: false,
    });
    const started = performance.now();
    const snapshots = [];
    const sample = () => {
      if (!child.pid) return;
      try { snapshots.push(processTreeSnapshot(child.pid)); } catch { /* short-lived process */ }
    };
    const sampler = setInterval(sample, sampleMs);
    sampler.unref();
    const stdout = [];
    const stderr = [];
    let timedOut = false;
    let nativeSample = "";
    let sampleDone = Promise.resolve();
    let escalation;
    const terminate = () => {
      if (child.exitCode !== null || child.signalCode !== null) return;
      child.kill("SIGTERM");
      escalation = setTimeout(() => {
        if (child.exitCode === null && child.signalCode === null) child.kill("SIGKILL");
      }, 2_000);
      escalation.unref();
    };
    const timer = setTimeout(() => {
      timedOut = true;
      // Capture a short native stack sample before terminating a stuck process.
      // macOS sample is optional; failure to collect must not block cleanup.
      if (sampleOnTimeout && process.platform === "darwin" && child.pid) {
        sampleDone = new Promise(resolve => {
          execFile("/usr/bin/sample", [String(child.pid), "1", "10"], {timeout:3000,maxBuffer:4*1024*1024}, (error, out, err) => {
            nativeSample = [out,err,error?.message].filter(Boolean).join("\n");
            terminate();
            resolve();
          });
        });
      } else terminate();
    }, timeoutMs);

    child.stdout.on("data", (chunk) => stdout.push(chunk));
    child.stderr.on("data", (chunk) => stderr.push(chunk));
    child.once("error", (error) => {
      clearTimeout(timer);
      clearInterval(sampler);
      rejectResult(error);
    });
    child.once("close", async (code, signal) => {
      const fetchProcessMs = performance.now() - started;
      clearTimeout(timer);
      clearTimeout(escalation);
      clearInterval(sampler);
      await sampleDone;
      const diagnostic = [Buffer.concat(stderr).toString("utf8").trim(), nativeSample && ("\n--- Native timeout sample ---\n" + nativeSample)].filter(Boolean).join("\n");
      const evidence = { partialHtml: Buffer.concat(stdout).toString("utf8"), diagnostic, exitCode: code, signal };
      if (timedOut) {
        rejectResult(Object.assign(new Error(`Koko core fetch timed out after ${timeoutMs} ms`), evidence));
        return;
      }
      if (code !== 0 || signal) {
        rejectResult(Object.assign(new Error(`Koko core fetch exited with ${signal || code}`), evidence));
        return;
      }
      resolveResult({
        html: evidence.partialHtml,
        diagnostic,
        fetchProcessMs,
        resourceSamples: snapshots.length,
        sampledPeakRssBytes: snapshots.length ? Math.max(...snapshots.map(s => s.rssBytes)) : null,
        sampledPeakVirtualMemoryBytes: snapshots.length ? Math.max(...snapshots.map(s => s.virtualMemoryBytes)) : null,
        sampledCpuPercent: snapshots.length ? snapshots.reduce((sum, s) => sum + s.cpuPercent, 0) / snapshots.length : null,
      });
    });
  });
}

class KokoCoreSession {
  constructor({ adapter, profileDirectory, onClose }) {
    this.adapter = adapter;
    this.profileDirectory = profileDirectory;
    this.onClose = onClose;
    this.closed = false;
    this.state = null;
  }

  async navigate(url, { waitUntil = "domcontentloaded", timeoutMs = 45_000, settleMs = 0, waitMs = 0 } = {}) {
    const started = performance.now();
    const args = [
      "fetch",
      "--dump", "html",
      "--with-base",
      "--wait-until", waitUntil,
      "--wait-ms", String(waitMs),
      "--observe-ms", String(settleMs),
      "--terminate-ms", String(timeoutMs + settleMs + 5_000),
      "--user-data-dir", this.profileDirectory,
      "--http-cache-dir", `${this.profileDirectory}/cache`,
      "--log-level", this.adapter.options.logLevel ?? "warn",
      url,
    ];
    this.state = null;
    if (this.closed) throw new Error("Koko core session is closed");
    const result = await runFetch(this.adapter.binary, args, {
      cwd: this.adapter.options.projectRoot,
      timeoutMs: timeoutMs + settleMs + 10_000,
      sampleOnTimeout: this.adapter.options.sampleOnTimeout ?? false,
      sampleMs: this.adapter.options.sampleMs ?? 100,
    });
    const { html, ...resources } = result;
    if (!/<html\b/i.test(html) || !/<\/html\s*>/i.test(html)) {
      throw Object.assign(new Error(`Koko core returned incomplete HTML (${html.length} bytes)`), {partialHtml: html, diagnostic: resources.diagnostic});
    }
    this.state = documentState(html, url);
    const durationMs = performance.now() - started;
    return {
      durationMs,
      navigationAckMs: durationMs,
      readyDurationMs: durationMs,
      settleMs,
      responseCount: null,
      httpStatus: null,
      responseUrl: null,
      ...resources,
    };
  }

  async evaluate() {
    if (!this.state) throw new Error("Koko core document is not ready");
    return this.state;
  }

  async close() {
    if (this.closed) return;
    this.closed = true;
    this.onClose?.(this);
    await removeTemporaryDirectory(this.profileDirectory);
  }
}

export class KokoCoreAdapter {
  static id = "koko-core";
  static label = "Koko Core direct fetch";

  constructor(options) {
    this.options = options;
    this.id = KokoCoreAdapter.id;
    this.label = KokoCoreAdapter.label;
    this.binary = resolve(options.kokoBin);
    this.sessions = new Set();
    this.launchMetrics = null;
    this.managesSettle = true;
  }

  get pid() {
    return null;
  }

  async launch() {
    if (!existsSync(this.binary)) throw new Error(`Koko binary not found: ${this.binary}`);
    this.launchMetrics = { processReadyMs: 0 };
    return this;
  }

  async newSession() {
    const profileDirectory = await temporaryDirectory("koko-core-benchmark-");
    const session = new KokoCoreSession({
      adapter: this,
      profileDirectory,
      onClose: (closed) => this.sessions.delete(closed),
    });
    this.sessions.add(session);
    return session;
  }

  async close() {
    await Promise.all([...this.sessions].map((session) => session.close()));
    this.sessions.clear();
  }
}
