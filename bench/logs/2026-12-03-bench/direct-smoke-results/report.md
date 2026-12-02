# Koko Browser Runtime Benchmark

Run: `2026-12-02T20-35-20-148Z`  
Captured: 2026-12-02T20:35:20.167Z  
Koko commit: `c9c3e7b6ed2dad8deda91ea51634034a85023173` (dirty worktree)  
Optimize mode: `unknown`  
Koko build label: `unspecified`
Chromium: not selected

## Results

| Suite | Workload | Baseline | Success | p50 ms | p95 ms | RSS MiB | incremental MiB/session | vs Chromium duration |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| startup | first-document | koko-cdp | 0/1 | — | — | — | — | — |
| navigation | small | koko-cdp | 0/1 | — | — | — | — | — |
| navigation | medium | koko-cdp | 0/1 | — | — | — | — | — |
| navigation | dynamic | koko-cdp | 0/1 | — | — | — | — | — |
| navigation | heavy | koko-cdp | 0/1 | — | — | — | — | — |
| session-lifecycle | create-and-dispose | koko-cdp | 0/1 | — | — | — | — | — |
| idle-memory | 1-sessions | koko-cdp | 0/1 | — | — | — | — | — |
| idle-memory | 2-sessions | koko-cdp | 0/1 | — | — | — | — | — |





## Duration distribution

| Suite | Workload | Baseline | min ms | p50 ms | p95 ms | p99 ms | max ms | stddev ms |
|---|---|---|---:|---:|---:|---:|---:|---:|
| startup | first-document | koko-cdp | — | — | — | — | — | — |
| navigation | small | koko-cdp | — | — | — | — | — | — |
| navigation | medium | koko-cdp | — | — | — | — | — | — |
| navigation | dynamic | koko-cdp | — | — | — | — | — | — |
| navigation | heavy | koko-cdp | — | — | — | — | — | — |
| session-lifecycle | create-and-dispose | koko-cdp | — | — | — | — | — | — |
| idle-memory | 1-sessions | koko-cdp | — | — | — | — | — | — |
| idle-memory | 2-sessions | koko-cdp | — | — | — | — | — | — |


## Cold-start attribution

Startup stage medians are shown for attribution; the p95 column remains the end-to-end first-document gate.

| Workload | Baseline | E2E p95 ms | Process ready p50 ms | App init p50 ms | First session p50 ms | Connect p50 ms | Context p50 ms | Target p50 ms | Attach p50 ms | Domains p50 ms | First navigation p50 ms |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| first-document | koko-cdp | — | — | — | — | — | — | — | — | — | — |



## Measurement contract

- Inputs are deterministic loopback-only HTML fixtures. Cache is disabled for measured sessions.
- Navigation latency ends at `DOMContentLoaded`; response signals remain subscribed for the configured settle window and are reported separately.
- Startup measures process launch through the first validated document.
- Koko session lifecycle includes opening one CDP connection because one Koko connection owns one browser context. Chromium direct CDP creates an isolated browser context on one browser process.
- Chromium memory is the RSS sum of its full descendant process tree. Koko is measured with the same process-tree algorithm.
- Warmups remain in raw JSONL but are excluded from summaries. Failures and timeouts remain in the success rate.
- The comparison covers runtime/API workloads, not pixel rendering parity, extension support, GPU composition, or full web-platform compatibility.


Raw observations and the captured environment are stored beside this report. Do not compare reports from different machines as if they were controlled A/B samples.
