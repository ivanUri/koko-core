# Bench test summary

## Result

- `npm run benchmark:test`: **39/39 passed** when run with normal system access.
- `node bench/runner.mjs --quick` with the rebuilt `zig-out/bin/koko`: **8/8 workloads passed**.
- Fixed smoke report: `direct-smoke-fixed-results/report.md`.

## Errors captured

1. Sandboxed test run failed only at `bench/tests/process-tree.test.mjs` with `spawnSync ps EPERM`. The same test passed when rerun with system access; this was an execution-environment restriction.
2. The old `zig-out/bin/koko` crashed at startup with `Segmentation fault at address 0x8`; all smoke lanes then timed out waiting for `/json/version`.
3. A clean `zig build benchmark` rebuilt V8 successfully but the Zig wrapper remained stuck after the Cargo layout step. It was stopped with exit code 130 and retained in `benchmark-smoke.log`.

## Fix

`src/core/js/Snapshot.zig` now passes the V8 15.8 indexed property handler configuration with the two new ABI fields (`index_of` and `iterable_to_list`). After rebuilding with `node scripts/build-with-v8.mjs dev`, the startup segfault disappeared and all quick benchmark workloads passed.

## Commands and artifacts

- Unit-test output: `benchmark-test-escalated.log`
- Environment-restricted run: `benchmark-test.log`
- Rebuild output: `build-with-v8-dev.log`
- Old-binary failure: `direct-smoke.log` and `direct-smoke-results/`
- Fixed smoke output: `direct-smoke-fixed.log` and `direct-smoke-fixed-results/`
- Clean-build wrapper hang: `benchmark-smoke.log`
