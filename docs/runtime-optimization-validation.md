# Runtime optimization validation

The code-cache and speculative-module-preload implementations are experimental
and off by default. Build the native wrapper again before attempting the
classic-cache feature (the C++ bridge now exposes CreateCodeCache).

```sh
zig build check
zig build test
npm run compatibility:test
npm run benchmark:test
cargo test --manifest-path src/core/layout/Cargo.toml --lib
cargo test --manifest-path src/core/stylo/Cargo.toml --lib
KOKO_SPECULATIVE_MODULE_PRELOAD=1 node bench/runner.mjs --suite network --baseline koko-cdp --koko-bin zig-out/bin/koko --iterations 5
node bench/runner.mjs --suite long-run,context-recycle --baseline koko-cdp --koko-bin zig-out/bin/koko --long-run-iterations 1000
```

Use a ReleaseFast binary and keep the flag-off run as a control. The long-run
suite now records steady-state RSS after warmup and intermediate checkpoints;
these are retention evidence, not proof of leak absence. Run module preload
with the flag off/on; the fixture checks execution, and server request
instrumentation is still needed to assert exact request counts. The code-cache
fixture at /code-cache.html is suitable for repeated same-session navigation;
full automated cache-hit/latency measurement remains open.

The cache stores serialized classic-script bytes only, not V8 handles, and
is limited to 8 MiB per isolate. It does not persist to disk or share bytes
across isolates. Do not enable by default without build and A/B evidence.
Runtime isolation in the one-shot pool now includes a unique invocation
profile directory; reuse-session mode intentionally retains slot state.
The layout snapshot root check prevents stale unrelated geometry, not general
CSS inline formatting support.

Remaining P0/P1: broader native WebIDL generation, module code cache, general
classic/CSS speculative fetch plus request-key/ownership validation,
full inline formatting, native memory profiling and hard multi-process
crash containment for serving mode, and actual upstream WPT execution.
