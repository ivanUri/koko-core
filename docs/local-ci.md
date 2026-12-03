# Local CI (Zig 0.17.1 / pinned Koko V8)

Run from the repository checkout with Node.js 22+, Zig 0.17.1, Git, and the native dependencies used by the existing build. The prebuilt V8 helper requires a pinned release for your host platform; macOS arm64 is the CI reference. No source V8 fallback is enabled. The first run may download V8 and build other dependencies. Subsequent runs reuse the existing .zig-cache and .koko-cache; do not delete them just to run checks.

| Command | Checks |
| --- | --- |
| `npm run ci:quick` | Formatting, pinned V8 verification, compile check (no executable build) |
| `npm run ci:full` | Quick + executable build + five migration-test evidence checks + unfiltered native tests + benchmark and compatibility unit tests |
| `npm run ci:runtime` | Quick + fresh executable build + runtime smoke benchmark |
| `npm run ci:runtime -- --stress` | Runtime smoke followed by long-run, concurrency, idle-memory and context-recycle stress benchmarks |

Full and runtime run `npm ci --ignore-scripts` (replaces node_modules with locked dependencies). Runtime evidence is saved in a new `bench-results/local-ci-*/` directory for each run. Stress is deliberately opt-in. Each command stops on the first failing step and exits nonzero; use `-- --plan` to list steps without running them.

## Optional pre-push gate

Check your current hook configuration first:

```sh
git config --show-origin --get core.hooksPath
```

If no other hooks are in use (including existing hooks in .git/hooks), enable the tracked hook for this clone:

```sh
git config --local core.hooksPath .githooks
```

This changes the hook directory for all Git hooks in the clone. If you have existing hooks, integrate the quick command into your existing pre-push hook instead. The supplied hook verifies that the pushed commit is checked out and the working tree is clean, then runs quick. It skips ref deletions, blocks on failure, and never runs a full/stress test automatically. Disable the opt-in with `git config --local --unset core.hooksPath` (restore any prior value if needed). GitHub Actions remains the independent clean-environment gate.

## Suggested workflow

Run quick during development; run full and runtime before merging the migration branch. A successful compile check is not proof of runtime ABI correctness. Keep the release pinned and compare stress results on equivalent hardware/build configurations.
