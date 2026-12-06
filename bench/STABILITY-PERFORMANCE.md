# Core Stability & Performance Sprint

Freeze new Web APIs. Missing APIs and ordinary compatibility errors stay in
the backlog; crashes and unbounded execution remain P0 even on incompatible
sites. No hostname-specific patches, fake APIs or reduced correctness to make
a benchmark faster.

## 1. Preserve the previous baseline

The direct-core runner defaults to `--lane legacy` (same wait and observation
defaults as the earlier 100-site run). The new lanes deliberately change the
lifecycle budget and sampling interval; do not compare them directly against
legacy timing.

## 2. Discover candidates and reproduce crash/hang

```sh
node bench/suites/real-sites-core.mjs --lane discovery \
  --timeout-ms 30000 --settle-ms 500 --save-html --allow-failures \
  --output bench-results/core-discovery
```

Each site has its own process/profile. The runner saves logs, HTML when
requested, raw JSONL and a report. Corpus exports:

- performance-candidates.json: all attempts captured a document with positive
  lifecycle completion and HTTP 2xx evidence, no detected JS/network errors,
  no confirmed block. Review the captured content before promotion.
- compatibility-backlog.json: failed capture, suspicious/blocked document,
  or compatibility/network error hints.
- stability-corpus.json: native crashes or timeouts, including crash signals
  observed after a deadline.
- needs-verification.json: incomplete evidence or repetitions. A missing log
  field is not a pass.

For focused diagnosis:
```sh
node bench/suites/real-sites-core.mjs --lane discovery --site tiki \
  --log-level debug --sample-on-timeout --save-html --allow-failures
```
Use a symbolized native build for crash stacks. On macOS sampling is best
effort; it only runs for the external timeout, not an earlier native exit.

## 3. Optimize verified sites, not the entire internet

Review HTML/title and expected site content, then copy/select 5–20 verified
entries from performance-candidates.json into a dedicated JSON catalog.
The performance lane requires an explicit site/catalog and >=3 repetitions.
Keep the same catalog, binary profile, resource policy, log level, wait,
settle, sample interval, and network conditions across runs.

```sh
zig build -Doptimize=fast --prefix zig-out-fast
node bench/suites/real-sites-core.mjs --lane performance \
  --site-file path/to/verified-sites.json --koko-bin zig-out-fast/bin/koko \
  --repeat 3 --timeout-ms 30000 --settle-ms 500 \
  --output bench-results/core-performance
```

This is a cold-process benchmark, including launch/teardown. P50/P95 latency,
sampled peak RSS, sampled CPU and content-size metrics are recorded per site.
The aggregate only contains sites whose every attempt remains eligible;
compare the same site IDs across runs and investigate any excluded site.
CPU percent is not CPU time; sampled RSS is not a guaranteed peak. HTTP and
lifecycle parsing depends on runtime info logs; absence of evidence excludes
a candidate, rather than assuming correctness. A clean log does not prove
all Web API semantics or hydration.

Use Instruments/Time Profiler or existing Stylo/Layout telemetry on the
slowest verified sites, then improve measured hot paths without API expansion.
Do not introduce a per-site special case. Run small smoke sets during edits
and the full 100-site discovery at milestones.

## 4. Regression

```sh
node --test bench/tests/real-sites-core.test.mjs
zig build test -Ddev=true -Doptimize=debug \
  -Dtest-filter="Runner: watchdog recovery preserves host cancellation"
```

The watchdog fix preserves the host-owned termination flag and re-applies
V8 termination if a host request raced cancellation of a local script
watchdog. Native build and test results must be checked before attributing
any crash or latency improvement to it.


## Five-second discovery (2026-12-06)

Use `--lane discovery --timeout-ms 5000 --settle-ms 0 --save-html --allow-failures`.
Rebuild the native binary first: discovery uses the new
`--dump-response-html-file` CLI option. It stores the received root HTML
before deferred parsing, plus the existing best-effort progress DOM sidecar.
The adapter prefers complete DOM evidence, otherwise raw response or partial
DOM. `PARTIAL_HTML` records the underlying failureStatus and htmlSource; it
is never promoted to the performance corpus. Native crashes remain CRASH
even if HTML was recovered. `no-html-corpus.json` lists attempts without
HTML evidence. Capture is heuristic; error/challenge/empty-shell responses
still require separate content validation. Raw HTML can be from an earlier
navigation within the attempt and may not be UTF-8.

A 5000ms process budget reserves 500ms for export and 1000ms for cancellation
and external kill (3500ms lifecycle wait at zero observation). SIGALRM
requests cancellation at 4000ms after arming; an independent native watchdog
exits 124 about 250ms later even if the handler is stuck. The parent still
enforces its own 5000ms process deadline. Process startup, scheduling jitter,
reaping, sidecar reads and report writing can add wall time. Do not use
`--sample-on-timeout` for this bounded crawl lane. Legacy mode retains its
historical parameters; explicit longer budgets are diagnostic experiments,
not comparable to this 5s run. Raw HTML/logs may contain secrets; redact
before pushing, preferably keep them in a private benchmark repository.

## Stability V4

The V3 capture count included two synthetic doctype/base-only documents (Reddit and CodePen). These are now excluded from HTML evidence. NO_HTML remains a stability failure; the generic Continue shopping interstitial is classified separately. Native crash evidence remains CRASH. The scheduler/realm lifetime hardening targets potential stale-context paths, not a proven Tiki stack trace; rerun the native regression suite and Tiki with symbols before claiming the crash resolved. The 5s process budget is unchanged.


## Stability V5 — export safety and crash localization

The V4 Shopify crash was after DCL and HTTP 200; its exact native stack is
unavailable. Fix export mutation (synthetic base is now written directly to
the output stream), respect the CSSOM snapshot flag on empty style nodes,
and make discovery use `--dump-dom-only` (no CSSOM materialization or
rendered shadow expansion). Existing normal exports keep their defaults.
Capture the first root HTML chunk and the complete body at the HTTP callback
boundary; raw response evidence can be incomplete and is not a compatibility
pass. CodePen had no observed response status in V4; the new root header,
first chunk, body-complete and lifecycle budget logs distinguish transport
from parser/scheduler stalls. Export, cookie persistence and browser teardown
phase markers are included in benchmark report rows.

Build with native symbols for crash reproduction:
```sh
node scripts/dev-build.mjs --zig=/opt/homebrew/bin/zig -- -Dstrip=false
```
This requires more disk space than the default stripped build. Rebuild
before running discovery because it uses the new CLI flag. Run Shopify and
Tiki repeatedly, then the same 100-site corpus with the unchanged 5-second
deadline. Do not claim Shopify/Tiki fixed without actual native runs.
