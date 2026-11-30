# Koko Core task status

## Baseline

- Starting commit: `43261be3e6dcc5874083b9bc6d0c043679394bc9`
- Current commit at audit start: `43261be3e6dcc5874083b9bc6d0c043679394bc9`
- Branch: `main`, synchronized with `origin/main`
- Host: macOS 15.3, arm64
- Toolchain: Zig `0.16.0` (`/opt/homebrew/bin/zig`), Cargo `1.100.0`, Rust `1.100.0`, Node `v22.19.0`
- Existing untracked user artifacts preserved: `runs/`, `src/core/layout/target/`
- Current ReleaseFast binary SHA-256: `8f71517d89ceab89ae7cb1df84ef138262fb7e4a35580d8d350407635d827d66` (`zig-out/bin/koko`, 76,975,144 bytes)

## Execution state

| Area | Status | Evidence / next action |
|---|---|---|
| Iframe navigation and lifecycle | in-progress | Implemented parser-late `src`/`srcdoc` presence tracking, rollback guards, detached/reinsert reconciliation, parser-state scheduling, and cancellation of detached-frame navigation queue entries. Current ReleaseFast iframe run: 27/29 passed. Remaining failures are `stale_iframe_document_markup_noop` (timeout) and `iframe_cross_origin_remove_releases_context` (2 origins remain instead of 1). |
| Worker and messaging lifecycle | implemented-partial | Implemented transfer-list prevalidation/rollback, FIFO-preserving queue removal, disabled-port pending delivery, worker registration rollback, and DOMException propagation. Current targeted ReleaseFast MessagePort run: 7/7 passed. |
| Stylo/Taffy/Parley correctness | in-progress | Confirmed and fixed an unconditional `buildLayoutNode` style-projection branch in `Frame.zig`; computed-style cache presence remains distinct from projected-layout revision. Full Stylo/Taffy validation is still pending. |
| Passive challenge diagnostics | implemented-partial | Native detector now uses exact path/domain boundaries and provider evidence without subtype claims. Targeted Zig test `passive provider evidence is bounded and does not match lookalike hosts`: 1/1; Node challenge/evidence tests pass. Relative URLs, redirects and response-header evidence remain outside native detector scope. |
| Direct-core benchmark | measured-with-known-failure | Final ReleaseFast binary, 1k-node one-iteration run: 7/8 workloads pass; shadow correctness marker still fails. Static 861.65 ms / 40.94 MB RSS, dynamic 194.87 ms / 42.30 MB, geometry 194.73 ms / 49.14 MB, churn 191.77 ms / 40.26 MB, iframe 198.89 ms / 41.89 MB, worker 200.63 ms / 40.03 MB, messaging 202.18 ms / 40.57 MB. Benchmark exits non-zero because the shadow marker is a real engine correctness failure, not a harness pass. |
| Build and local regressions | build-pass-tests-fail | Final `zig build -Doptimize=ReleaseFast` succeeds. Current targeted results are MessagePort 7/7 and iframe 27/29. The full suite has not been rerun after the consolidated batch; previous full run reached known iframe failures and then SIGSEGV. |
| WPT | blocked-by-environment | No pinned WPT checkout, `wpt`, `wpt-run` or `wptserve` is available in this workspace; no WPT pass/fail count is claimed. |
| LexBench L2 | not-integrated | Manifest validation confirms 182 L2 tasks, but the Koko experimental runner only exposes `l1.raw_cdp`; no L2 Koko adapter exists, so no L2 score is claimed. |
| Cleanup | pending | Verify deleted legacy references and build graph after correctness baseline. |

## Commands executed

- `git status --short`
- `git rev-parse HEAD`
- `git rev-list --left-right --count origin/main...HEAD`
- `find codex-tasks -type f -name '*.md' -print`
- Codebase architecture and call-graph audit through codebase-memory.
- `command -v zig`, `zig version` was unavailable through the stale `/Users/huydev/.local/bin/zig` path; repository Zig is `/opt/homebrew/bin/zig`.
- `node --check` on modified direct-core/process-tree/live-evidence modules and new tests: pass.
- `node --test bench/tests/*.test.mjs bench/common/*.test.mjs`: 30 pass, 0 fail.
- Direct-core audit before fix: 0/8 at 1k because the adapter used `--wait-ms 0` and emitted only `<!DOCTYPE html>`.
- Current ReleaseFast direct-core artifacts: `runs/direct-core-releasefast-1000.json`, `runs/direct-core-releasefast-10000.json`, `runs/direct-core-releasefast-100000.json`; each has 7/8 passing workloads, with only the shadow geometry marker failing.
- `zig build check -Doptimize=ReleaseFast`: pass after fixing two inferred error-set cycles in iframe reconciliation and the CSSOM error-set boundary.
- `zig build -Doptimize=ReleaseFast`: pass after the projection fix; latest binary SHA-256 `2f8aa4a3044a432f6946be0be9f7a1d23a4a46ef8a5f0ca46643314f44e12bd3`, 73 MB on this host.
- Lifecycle batch: `Frame.isDocumentParsing` now blocks only while parser state is incomplete; detached iframe queue entries are canceled before deferred teardown; `MessagePort` preserves disabled-port FIFO delivery; `Worker.postMessage` exposes transfer failures as DOM exceptions; `testing.runWebApiTest` no longer holds a V8 local scope across `runner.tick()`.
- `TEST_FILTER='MessagePort' zig build test -Doptimize=ReleaseFast`: **7/7 pass** on the current test artifact.
- `TEST_FILTER='iframe' zig build test -Doptimize=ReleaseFast`: **27/29 pass**. Remaining: `stale_iframe_document_markup_noop.html` timeout and `iframe_cross_origin_remove_releases_context.html` expected 1 origin, found 2.
- Final `zig build -Doptimize=ReleaseFast`: pass; production binary `zig-out/bin/koko`, SHA-256 `8f71517d89ceab89ae7cb1df84ef138262fb7e4a35580d8d350407635d827d66`, 76,975,144 bytes.
- Full `zig build test -Doptimize=ReleaseFast`: failed at runtime after iframe location/history regressions and a SIGSEGV; it is not a green validation result.
- Historical targeted `TEST_FILTER='MessagePort' zig build test -Doptimize=ReleaseFast`: 3/7 passed before the queue, worker error and test-harness scope fixes. The current result is recorded above as 7/7.
- Targeted `TEST_FILTER='passive provider evidence' zig build test -Doptimize=ReleaseFast`: 1/1 pass.
- Full ReleaseFast test rerun with localhost permission: iframe failures were `iframe_initial_about_blank` (timeout), `iframe_location_owner_browsing_context` (JsException), and `iframe_history_isolated_from_parent` (JsException); the process then terminated with SIGSEGV. Earlier sandboxed run is invalid as a correctness result because its fixture server could not bind.
- Current targeted ReleaseFast `TEST_FILTER='MessagePort'` with localhost permission: 7/7 passed, including stale iframe realm, inter-task microtask ordering, transfer rollback and FIFO.
- Current targeted ReleaseFast `TEST_FILTER='iframe'` with localhost permission: 27/29 passed; location/history and prior iframe lifecycle regressions are green. The two remaining failures are listed above.
- Final ReleaseFast direct-core benchmark (`nodes=1000`, `iterations=1`, `warmup=0`, `settle=100ms`): 7/8 workloads passed; shadow workload failed its geometry marker. This run used `/private/tmp/direct-core-final-1000.json` and the final binary SHA-256 above.
- LexBench manifest validation: 1,928 tasks across 18 subsets; `l2.web_platform` contains 182 tasks. No Koko L2 runner is present.
- Experimental LexBench raw-CDP run against binary `2f8aa4a3044a432f6946be0be9f7a1d23a4a46ef8a5f0ca46643314f44e12bd3`: 301/375 pass, 68 fail, 3 unsupported, 3 timeout; all 68 semantic failures are CDP coverage/behavior failures, with 3 tracing tasks unsupported. This is L1 only and does not produce an L2 score.
- WPT availability check: `wpt`, `wpt-run`, `wptserve` and a local WPT checkout were absent.
- Node static/benchmark regression suite after changes: 20/20 in the exact local command (`node --test bench/common/*.test.mjs bench/tests/regression.test.mjs bench/tests/direct-core.test.mjs`); the broader agent run reported 30/30.
- Build/test invocations tracked for this batch: 20 total, including the successful final ReleaseFast binary build, targeted diagnostic runs, MessagePort validation and iframe validation. One attempted stale Zig path failed before invoking a compiler; it is not counted as a build.

### Projection-fix comparison

The deterministic direct-core runs use the same host, fixtures, ReleaseFast profile, one iteration, no warmup and 100 ms settle time. Compared with the pre-fix artifacts, the latest one-shot geometry timings changed by approximately -0.6% (1k), -0.9% (10k) and -0.7% (100k); sampled geometry RSS changed by +3.6% (1k), +2.9% (10k) and +0.1% (100k). This does not establish a meaningful end-to-end improvement because the benchmark currently exercises fresh layout construction rather than repeated layout flushes. The shadow workload remains a correctness-marker failure in both revisions.

## Known measured evidence before this execution

- Direct-core live crawl: 97/101 exported successfully in `runs/sites-100-core/`; this is live external traffic, not a deterministic compatibility gate.
- Previous CDP live crawl: 20/101, with a server-wide socket failure cascade; keep separate from core results.
- Stylo unit tests previously recorded: 12/12 pass; this must be revalidated against the current binary/source revision.

## Rules for updates

- Do not mark a task verified without command, fixture, build mode and actual counts.
- Keep live-site challenge evidence separate from engine failures.
- Do not commit benchmark exports, logs or generated build caches.
- Centralize expensive builds and validate independent fixes in batches.
