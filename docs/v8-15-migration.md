# Zig 0.17.1 / V8 15.8 migration gates

The source dependency is pinned to Koko V8 commit `51dd3c979a9c41c6588ce79e43d6a22aa269b0ff`.
The published v0.1.0 macOS arm64 artifact remains an older release and must not
be used with the new source identity until a matching Koko V8 release is
published and the Core lock is updated.

- WebAPI registration: enumerate declarations, not instance fields; run the registration/receiver smoke test and collection regression tests.
- Runtime ABI: call the existing native sizeof checks before constructing CreateParams/HandleScope and loading snapshots. This is not full offset/alignment validation; that needs a new wrapper release.
- Microtask queues: keep cppgc roots until V8 clears the associated stable weak Global; reclaim outside active checkpoints and native callbacks. At shutdown clear weak handles before freeing their storage. A pending job can keep a retired realm alive; stress-test retention. Explicit native detach and safe cancellation are follow-up work; do not pump retired queues to force collection.
- Receiver semantics: V8 15.8 property interceptors supply Holder, not the original receiver. Core exposes this as getHolder; Window named lookup resolves the holder's creation context and never falls back to the caller's document for a detached holder. Ordinary WebIDL accessors already use FunctionCallbackInfo; verify inherited collection access, Reflect.get/set, descriptors, strict setters, invalid receivers. Do not claim full parity.
- CI: verify the release checksum and manifest, build and test with the release profile. Linux needs its own published native artifact.
- Snapshot: generate a new snapshot only after registration and lifecycle tests pass. Never reuse V8 14 bytes.
- Compare lifecycle/WPT/networking and repeated navigation RSS against the old Core. Shared linking, incremental compilation and runtime performance improvements remain separate experiments.

Commands (macOS arm64):
```sh
node scripts/build-with-v8.mjs verify
node scripts/build-with-v8.mjs dev
node scripts/build-with-v8.mjs test -Dtest-filter="V8 migration"
node scripts/build-with-v8.mjs test
```

## Reproducible migration gates

The v0.1.0 indexed-handler adapter is intentionally retained until a new
signed-off Koko V8 artifact is pinned. ABI changes require updating the
canonical Koko V8 commit, manifest identity, release lock digest and Snapshot
adapter together. Do not relabel or overwrite v0.1.0.

```sh
npm ci --ignore-scripts
node scripts/build-with-v8.mjs dev
bash scripts/migration-benchmark.sh smoke
bash scripts/migration-benchmark.sh stress
# Use a preserved old binary with matching Core optimization and host settings:
bash scripts/migration-benchmark.sh compare bench-results/v8-ab /absolute/path/to/old-koko
```

Stress covers 1,000 measured reused-session navigations, 16/32 concurrent sessions, and 100 measured context recycling cycles. Each suite must exit successfully; inspect RSS checkpoints for retained memory (no universal leak threshold has been established). A/B compares deterministic groups using the existing strict regression gate, default 10% threshold. Both binaries must use matching optimization, fixtures and hardware; set KOKO_OPTIMIZE to the actual build mode and KOKO_BIN to the candidate. Keep outputs outside tracked source and retain environment.json. Do not infer performance improvement from smoke results or dirty worktree logs.

CI runs native tests plus a strict quick smoke against the pinned release profile. External WPT requires the separately installed WPT corpus and runner; use scripts/probe-product-wpt.sh only in an isolated test environment and compare actual per-test results, not merely process liveness. Full WPT, Linux release and Shared V8 are not verified by this gate.

## 2026-12-03 follow-up

CI first-failure: Stylo dependency invalidation fixture. Preserve original author CSS after CSSOM materialization and conservatively invalidate if DOM metadata synchronization fails. The regression now asserts exact computed colors through both named access and getPropertyValue, including insertion, attribute change and removal. These are source-level corrections; the previous :has() failure does not by itself prove which layer failed. Rerun the fixture and full native suite before declaring the issue resolved. CI collects the full native test log and independently attempts smoke after a successful build, without masking native test failure.

## Interceptor ABI follow-up

V8 15.8 uses `Intercepted : uint32_t { kNo = 1, kYes = 0 }`; the previous Core callbacks returned legacy u8 booleans. Core now declares the native callback types and configuration layout in InterceptorAbi.zig, including void enumerators and result-returning descriptors. This is a compatibility shim for the pinned v0.1.0 native archive, not a claim of full receiver parity. Move the declarations into the next producer release once rebuilt and tested; do not change the pinned wrapper hash without publishing its matching archive. CI filters at runtime and checks that each migration regression actually ran.
