import assert from "node:assert/strict";
import { mkdtemp, readFile, rm } from "node:fs/promises";
import os from "node:os";
import path from "node:path";
import test from "node:test";
import { classify, collectErrors, writeEvidenceReports } from "./live-evidence.mjs";

test("live evidence normalizes structured errors and diagnostics", () => {
  const result = collectErrors({
    runs: [{
      baseline: "koko-core",
      results: [{
        url: "https://example.test/one",
        index: 0,
        success: false,
        error: { message: "request timed out" },
        diagnostic: Buffer.from("TypeError: bad value\n"),
      }, {
        url: "https://example.test/two",
        index: 1,
        success: false,
        error: "HTTP 503",
        diagnostic: { message: "ERROR upstream" },
        httpStatus: 503,
      }],
    }],
  });

  assert.equal(result.errors.length, 4);
  assert.ok(result.groups.some((group) => group.category === "timeout"));
  assert.ok(result.groups.some((group) => group.category === "javascript-webapi"));
  assert.ok(result.groups.some((group) => group.category === "http"));
  assert.equal(classify({ message: "HTTP 429" }), "http");
});

test("evidence reports create their directory and escape untrusted fields", async () => {
  const root = await mkdtemp(path.join(os.tmpdir(), "koko-live-evidence-"));
  const directory = path.join(root, "nested", "report");
  try {
    await writeEvidenceReports({
      schemaVersion: 2,
      commit: "<script>alert(1)</script>",
      binarySha256: "abc",
      host: { platform: "test" },
      options: { urlsFile: "fixture.txt" },
      startedAt: "2026-01-01T00:00:00.000Z",
      runs: [{
        baseline: "koko-core",
        summary: {},
        results: [{
          url: "https://example.test/?q=\"><script>",
          index: 0,
          success: false,
          error: "Document validation failed",
          exportFile: "exports/<untrusted>.html",
        }],
      }],
    }, directory);

    const html = await readFile(path.join(directory, "report.html"), "utf8");
    const retryUrls = await readFile(path.join(directory, "retry-urls.txt"), "utf8");
    assert.match(html, /&lt;script&gt;alert\(1\)&lt;\/script&gt;/);
    assert.doesNotMatch(html, /<script>alert\(1\)<\/script>/);
    assert.match(html, /&quot;&gt;&lt;script&gt;/);
    assert.match(retryUrls, /https:\/\/example\.test/);
  } finally {
    await rm(root, { recursive: true, force: true });
  }
});
