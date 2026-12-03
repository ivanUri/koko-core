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
