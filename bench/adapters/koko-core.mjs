import { existsSync } from "node:fs";
import { readFile } from "node:fs/promises";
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

export function hasHtmlEvidence(html) {
  // Doctype and injected <base> alone are not website HTML evidence.
  return typeof html === "string" && /<(?:html\b|head\b|body\b|title\b|main\b|article\b|div\b|p\b|section\b|h[1-6]\b|a\s|script\b|meta\b|link\b|img\b|table\b|form\b)/i.test(html.replace(/<!--[\s\S]*?-->/g, ""));
}

export function chooseHtmlEvidence(stdout, dom, response) {
  // A complete DOM beats a partial DOM; original response is explicitly
  // labelled and can never become a performance candidate by itself.
  const candidates = [[stdout,"stdout"],[dom,"progress-dom"]];
  for (const [html,source] of candidates) if (hasHtmlEvidence(html) && /<\/html\s*>/i.test(html)) return {html,source};
  if (hasHtmlEvidence(response)) return {html:response,source:"raw-response"};
  for (const [html,source] of candidates) if (hasHtmlEvidence(html)) return {html,source};
  return {html:"",source:null};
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

// In deadline mode, reserve time for native cancellation and teardown
// inside the configured process budget, not on top of it.
export function coreFetchBudget({timeoutMs, settleMs, waitMs, hardDeadline = false}) {
  if (!hardDeadline) return {waitMs, nativeMs:timeoutMs+settleMs+5000, externalMs:timeoutMs+settleMs+10000};
  const nativeMs = timeoutMs - 1000;
  if (nativeMs <= settleMs+500) throw new Error("Hard deadline must exceed observation plus 1500ms export/cancellation reserve");
  return {waitMs:Math.min(waitMs, nativeMs-settleMs-500), nativeMs, externalMs:timeoutMs};
}

function runFetch(binary, args, { cwd, timeoutMs, sampleOnTimeout = false, sampleMs = 100, hardDeadline = false }) {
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
      // A hard deadline has no extra SIGTERM grace or post-deadline sampling.
      // The native host deadline was armed earlier for graceful cleanup.
      if (hardDeadline) {
        if (child.exitCode === null && child.signalCode === null) child.kill("SIGKILL");
        return;
      }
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
      const resourceMetrics = {fetchProcessMs,resourceSamples:snapshots.length,
        sampledPeakRssBytes:snapshots.length ? Math.max(...snapshots.map(s=>s.rssBytes)) : null,
        sampledCpuPercent:snapshots.length ? snapshots.reduce((sum,s)=>sum+s.cpuPercent,0)/snapshots.length : null};
      const evidence = { partialHtml: Buffer.concat(stdout).toString("utf8"), diagnostic, exitCode: code, signal, resourceMetrics };
      // The native --terminate-ms deadline exits with 124 when it has to
      // abandon a callback that V8 cannot interrupt. Preserve TIMEOUT
      // classification instead of reporting that expected deadline as a
      // generic process failure.
      const nativeDeadline = code === 124; // dedicated native fetch deadline exit
      if (timedOut || nativeDeadline) {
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
    const hardDeadline = this.adapter.options.hardDeadline ?? false;
    const budget = coreFetchBudget({timeoutMs, settleMs, waitMs, hardDeadline});
    const responseFile = resolve(this.profileDirectory,"response.html");
    const domFile = resolve(this.profileDirectory,"progress.html");
    const captureEvidence = this.adapter.options.lane === "discovery";
    const args = [
      "fetch",
      "--dump", "html",
      "--with-base",
      "--wait-until", waitUntil,
      "--wait-ms", String(budget.waitMs),
      "--observe-ms", String(settleMs),
      "--terminate-ms", String(budget.nativeMs),
      "--user-data-dir", this.profileDirectory,
      "--http-cache-dir", `${this.profileDirectory}/cache`,
      "--log-level", this.adapter.options.logLevel ?? "warn",
      ...(captureEvidence ? ["--dump-dom-only","--dump-response-html-file",responseFile,"--dump-html-file",domFile] : []),
      url,
    ];
    this.state = null;
    if (this.closed) throw new Error("Koko core session is closed");
    let result;
    const recover = async stdout => chooseHtmlEvidence(stdout,
      captureEvidence ? await readFile(domFile,"utf8").catch(()=> "") : "",
      captureEvidence ? await readFile(responseFile,"utf8").catch(()=> "") : "");
    try {
      result = await runFetch(this.adapter.binary, args, {
        cwd: this.adapter.options.projectRoot,
        timeoutMs: budget.externalMs,
        hardDeadline,
        sampleOnTimeout: this.adapter.options.sampleOnTimeout ?? false,
        sampleMs: this.adapter.options.sampleMs ?? 100,
      });
    } catch (error) {
      const evidence = await recover(error.partialHtml ?? "");
      error.partialHtml = evidence.html;
      error.htmlSource = evidence.source;
      throw error;
    }
    const { html, ...resources } = result;
    if (!/<html\b/i.test(html) || !/<\/html\s*>/i.test(html)) {
      const evidence = await recover(html);
      throw Object.assign(new Error(`Koko core returned incomplete HTML (${html.length} bytes)`), {partialHtml:evidence.html,htmlSource:evidence.source,diagnostic:resources.diagnostic,resourceMetrics:resources});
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
