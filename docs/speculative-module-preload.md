# Experimental speculative module hints

Enable with `KOKO_SPECULATIVE_MODULE_PRELOAD=1` on a local ReleaseFast build.
The default path is unchanged.

The initial stage scans at most 64 KiB of UTF-8 root document HTML and queues
at most 16 unique, simple explicit modulepreload hints from the start of the
head. It uses the existing module import map and LoadGuard; it does not execute
scripts, fetch arbitrary classic scripts/stylesheets, or create a second cache.

Discovery supports ordinary charset/name metadata, simple titles and void link tags.
It deliberately stops at ambiguous syntax, a base element, a policy
meta tag, executable script, template, or other unsupported head content.
Cross-origin paths, credentials/integrity attributes, and documents with a
parsed CSP header or injected script are excluded. The authoritative HTML
parser still handles all links, including unsupported ones.

Validation before enabling by default:
- Run the PreloadHints unit tests via the project's Zig test build.
- Use a local HTTP fixture with explicit modulepreload links and a module
  importing them; compare request count and execution order with flag off/on.
- Test failed/redirected module requests, navigation cancellation, and CSP.
- Compare DCL, load, TTFB, transferred bytes and p95 navigation latency.
- Do not enable by default if duplicate requests or lifecycle regressions occur.

Remaining work: standards-aware tokenization beyond the conservative prefix,
classic script/CSS response reuse and request-policy keys, in-flight top-level
module reuse, and cross-engine benchmark evidence.
