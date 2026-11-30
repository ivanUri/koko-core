# Codex consolidated task queue

Start with PROMPT.md. PRs #2, #3 and #4 are merged into main; reconcile against current source.
1. iframe-worker/README.md: prioritize iframe navigation, isolation and lifecycle; worker tasks after iframe.
2. core/README.md: existing core diagnostics and benchmark tasks.
3. challenge/README.md: native passive challenge diagnostics.
4. benchmark/README.md: current benchmark and profiling tasks.

Read ARCHITECTURE.md and latest main, inspect diffs, reconcile duplicate tasks. Use independent subagents with nonoverlapping ownership. First audit all source changes and collect diagnostics; build ReleaseFast centrally, run local regressions and pinned WPT, collect all failures and fix in batches. Preserve caches. Do not mark unexecuted tests passed. Update this folder with actual results. No CDP expansion.

## Iframe-specific validation
- New srcdoc NavigateOpts payload lifetime: ensure no retained pointer into released queued navigation arena, including notifications.
- Verify initial srcdoc parser and navigationStore commit, base snapshot, empty markup, readyState and load ordering.
- Verify srcdoc replacement creates a new Document and preserves WindowProxy; old timers/fetch/worker callbacks cannot run.
- Audit failure rollback and reentrant detach before any frame deinit; pending loads must not underflow or leak.
- Fix generic attribute mutation and removal, committed sandbox state and actual caller origin checks.
- Run multi-origin WPT; no weakening of security guards.
