# Master Codex execution prompt

Act as lead engineer and orchestrator for Koko Core. This file is the permanent entry point for executing the task queue. Read all Markdown files recursively under codex-tasks/, inspect current main and working-tree changes, and reconcile stale TODOs against actual implementation and test evidence. Do not redo completed work.

## Execution
1. Record starting commit, environment, toolchain, build mode and existing changes. Preserve user changes and caches.
2. Audit in parallel using subagents when available: iframe/lifecycle; worker/messaging; Stylo/Taffy/Parley; passive challenge diagnostics; benchmark/profiling; WPT/LexBench. Assign disjoint file ownership; orchestrator owns shared Frame/Session changes and integration. If subagents are unavailable, execute sequentially.
3. Prioritize compile blockers and P0 correctness before P1 optimization. Collect diagnostics across modules and fix in batches. Centralize builds; do not rebuild after each individual edit. Preserve Zig, Rust and V8 caches.
4. Implement actual fixes, not just plans. Validate iframe navigation, document identity, pending loads, teardown, origin and sandbox guards before worker lifecycle changes. Complete passive native challenge reporting and structured benchmark integration; no CAPTCHA interaction or solving.
5. Build ReleaseFast using repository-supported commands. Run local regressions, unit tests, pinned WPT and LexBench L2 with correct fixtures and origins. Record exact commands, pass/fail/skip counts and blockers. Never weaken assertions or security restrictions.
6. Run deterministic direct-core benchmarks at 1k, 10k and 100k nodes; verify asynchronous completion and correctness. Measure startup, navigation, CPU, process-tree RSS, concurrency at 1/4/8/16 sessions, repeated navigation and memory stability. Profile V8, parser, DOM, style, layout, text and teardown before optimizing. Use identical host, build mode, fixtures, wait policy and sample counts for comparisons; report binary hash and sample counts. Separate live-site challenge evidence from engine failures without silently excluding failures.
7. Complete remaining P1 tasks only after correctness baseline and profiling. No CDP expansion, Blink integration, Skia, visual renderer or unrelated dependencies.
8. Continue through independent tasks when blocked. Do not fabricate results or claim unexecuted tests passed. Do not overwrite unrelated changes or push remote changes without authorization.

## Acceptance and reporting
Maintain codex-tasks/STATUS.md with starting/current commit, task status (pending/in-progress/implemented-unverified/verified/blocked), commands, actual test counts, benchmark before/after, artifacts, blockers and next steps. Update individual task files when evidence changes; preserve unresolved tasks. Report build status, iframe/worker correctness, native challenge JSON coverage, WPT/LexBench results, benchmark and profiling results, memory/concurrency results and commit references. Distinguish unavailable baselines from measured regressions. Keep this master prompt reusable; future task additions are discovered automatically from the folder.

Work autonomously within the authorized repository scope. Finish all feasible tasks rather than stopping after the first issue. If essential local prerequisites are missing, document the exact blocker and continue other work.
