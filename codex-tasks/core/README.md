# Core stabilization handoff

Base: 01f8a0add982e89846f9cff6ae0c2c95ca0246f8.
This branch is source-only; no build or runtime tests have been executed.

## Implemented (pending validation)
- Cache mutation scope per invalidation batch; take pending removal set instead of cloning; walk each candidate's ancestor chain once for removal cleanup.
- Process pending removals even when stylesheet invalidation cleared the pending mutation map.
- Regression gate detects lower success rate, absent current metrics, empty comparisons and missing expected groups in strict mode.
- Stylo benchmark accepts up to 100,000 nodes and validates computed color/padding instead of only counting string lengths.

## CODEX TODO — P0
- Review branch diff and compile once in ReleaseFast; run all regression, WPT, LexBench L2 and benchmark suites, collecting failures before repairing. Preserve build caches.
- Validate removal cleanup after stylesheet replacement, same-turn reinsert, detached reads, nested shadow roots and reparenting. Check Rust sidecar counts and no stale geometry.
- Add fault injection for failed projection revision query across Frame.flushLayout; assert retry actually happens.
- Add regression-gate unit tests for zero successes, missing groups/metrics, lower success rate and real-site exclusion; verify CLI treats inconclusive as non-pass in strict mode and reporting tolerates successRate violations.
- Add counters through existing Rust/C/Zig/Window diagnostics ABI: invalidation candidates, invalidated nodes, scope lookups, full invalidations, live/reclaimed records, layout nodes visited, projection skips/retries and geometry snapshots. Update ABI consistently.
- Add deterministic Shadow DOM, single-node geometry mutation, 100k insert/remove churn and repeated navigation workloads with correctness checks and CPU/RSS samples. Compare identical ReleaseFast environments and sample counts; record environment and binary SHA.
- Profile invalidation, style projection, layout, text, V8 startup and navigation. No performance claims until measured.

## CODEX TODO — P1, separate changes after baseline
- Native Stylo pre-mutation snapshots and dependency-aware restyle traversal; preserve conservative fallback for unproven dependencies. Audit sibling/relative selectors, slot assignment and shadow scopes.
- Direct typed Stylo-to-Taffy/Parley mapping; retain Zig DOM/lifecycle ownership and CSSOM semantics.
- Incremental dirty subtree layout and geometry synchronization.
- IndexedDB maintained secondary indexes with transactional semantics.
- V8 startup and legacy cleanup only after profiling.

Do not expand CDP, add major dependencies or build a visual renderer. Batch fixes using independent agents; build and validate centrally, not after each individual error.

## Direct Core benchmark follow-up (source-only)
- Added bench/suites/direct-core.mjs: deterministic static, dynamic, geometry, churn and shadow fixtures; serialized DOM correctness markers, binary SHA and host metadata.
- Direct fetch adapter samples child process RSS/VMS/ps CPU every 100 ms; short-lived processes may have no samples. These are sampled per-process values, not aggregate concurrent peak or interval CPU time. Sampling itself can perturb latency.
- Live crawl exports per-fetch samples; unknown final URL remains null instead of pretending requested URL is final.
- CODEX TODO P0: run node --check on modified JS, validate direct suite at 1k/10k/100k nodes; check marker serialization and shadow geometry, measure sampler overhead, add opt-out and aggregate concurrent resource sampling. Add regression unit tests and wire sampled metrics into regression gates only for equivalent measurement modes.
- CODEX TODO P0: implement native phase timings and counters across Zig/Rust ABI, expose them in direct fetch machine-readable diagnostics without contaminating HTML stdout. The current suite measures end-to-end only; no native phase timings implemented yet.
- CODEX TODO P1: compare direct fetch and CDP using equivalent fixtures, process lifetimes and settle conditions; do not label difference as pure CDP overhead.
