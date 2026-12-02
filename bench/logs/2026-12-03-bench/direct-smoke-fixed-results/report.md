# Koko Browser Runtime Benchmark

Run: `2026-12-02T20-38-42-610Z`  
Captured: 2026-12-02T20:38:42.621Z  
Koko commit: `c9c3e7b6ed2dad8deda91ea51634034a85023173` (dirty worktree)  
Optimize mode: `unknown`  
Koko build label: `unspecified`
Chromium: not selected

## Results

| Suite | Workload | Baseline | Success | p50 ms | p95 ms | RSS MiB | incremental MiB/session | vs Chromium duration |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| startup | first-document | koko-cdp | 1/1 | 1315.86 | 1315.86 | — | — | — |
| navigation | small | koko-cdp | 1/1 | 1.48 | 1.48 | — | — | — |
| navigation | medium | koko-cdp | 1/1 | 9.49 | 9.49 | — | — | — |
| navigation | dynamic | koko-cdp | 1/1 | 11.58 | 11.58 | — | — | — |
| navigation | heavy | koko-cdp | 1/1 | 362.40 | 362.40 | — | — | — |
| session-lifecycle | create-and-dispose | koko-cdp | 1/1 | 41.81 | 41.81 | — | — | — |
| idle-memory | 1-sessions | koko-cdp | 1/1 | 43.18 | 43.18 | 48.20 | 12.06 | — |
| idle-memory | 2-sessions | koko-cdp | 1/1 | 70.03 | 70.03 | 53.80 | 8.83 | — |




## Scale signals

| Suite | Workload | Baseline | p95 ms | pages/s | RSS/session MiB | VMS/session MiB | Threads | CPU % | pages/GB | pages/CPU-s |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| idle-memory | 1-sessions | koko-cdp | 43.18 | — | 12.06 | 1796.05 | 14 | 19.60 | — | — |
| idle-memory | 2-sessions | koko-cdp | 70.03 | — | 8.83 | 1796.11 | 15 | 25.10 | — | — |


## Duration distribution

| Suite | Workload | Baseline | min ms | p50 ms | p95 ms | p99 ms | max ms | stddev ms |
|---|---|---|---:|---:|---:|---:|---:|---:|
| startup | first-document | koko-cdp | 1315.86 | 1315.86 | 1315.86 | 1315.86 | 1315.86 | 0.00 |
| navigation | small | koko-cdp | 1.48 | 1.48 | 1.48 | 1.48 | 1.48 | 0.00 |
| navigation | medium | koko-cdp | 9.49 | 9.49 | 9.49 | 9.49 | 9.49 | 0.00 |
| navigation | dynamic | koko-cdp | 11.58 | 11.58 | 11.58 | 11.58 | 11.58 | 0.00 |
| navigation | heavy | koko-cdp | 362.40 | 362.40 | 362.40 | 362.40 | 362.40 | 0.00 |
| session-lifecycle | create-and-dispose | koko-cdp | 41.81 | 41.81 | 41.81 | 41.81 | 41.81 | 0.00 |
| idle-memory | 1-sessions | koko-cdp | 43.18 | 43.18 | 43.18 | 43.18 | 43.18 | 0.00 |
| idle-memory | 2-sessions | koko-cdp | 70.03 | 70.03 | 70.03 | 70.03 | 70.03 | 0.00 |


## Cold-start attribution

Startup stage medians are shown for attribution; the p95 column remains the end-to-end first-document gate.

| Workload | Baseline | E2E p95 ms | Process ready p50 ms | App init p50 ms | First session p50 ms | Connect p50 ms | Context p50 ms | Target p50 ms | Attach p50 ms | Domains p50 ms | First navigation p50 ms |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| first-document | koko-cdp | 1315.86 | 1050.10 | 62.56 | 259.67 | 1.70 | 2.59 | 253.86 | 0.43 | 1.10 | 4.86 |



## Measurement contract

- Inputs are deterministic loopback-only HTML fixtures. Cache is disabled for measured sessions.
- Navigation latency ends at `DOMContentLoaded`; response signals remain subscribed for the configured settle window and are reported separately.
- Startup measures process launch through the first validated document.
- Koko session lifecycle includes opening one CDP connection because one Koko connection owns one browser context. Chromium direct CDP creates an isolated browser context on one browser process.
- Chromium memory is the RSS sum of its full descendant process tree. Koko is measured with the same process-tree algorithm.
- Warmups remain in raw JSONL but are excluded from summaries. Failures and timeouts remain in the success rate.
- The comparison covers runtime/API workloads, not pixel rendering parity, extension support, GPU composition, or full web-platform compatibility.


Raw observations and the captured environment are stored beside this report. Do not compare reports from different machines as if they were controlled A/B samples.
