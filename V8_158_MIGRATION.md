# V8 15.8 migration (experimental)

Target: V8 15.8.62.87, immutable revision `83c15b5eaa4150e2ea9151923c0cb917be0e5d2a` ([upstream tag](https://github.com/v8/v8/tree/15.8.62.87)). Chrome 158.0.8127.107 (2026-12-01) pins 15.8.62.84 in its [DEPS](https://github.com/chromium/chromium/blob/158.0.8127.107/DEPS); the chosen newer patch is on the same V8 branch. This is not a claim of Chrome-equivalent security or compatibility.

## Implemented

- Pin version and source revision; new revision-specific checkout path and initial checkout revision verification.
- Fail C++ compilation against stale version headers.
- Bump archive metadata schema and include exact revision; strict verification by default for prebuilt archives. Record metadata only at trusted artifact production time. No old V8 archive or snapshot should be reused.
- Retain existing pointer compression, sanitizer and sandbox settings, native dependency pins and C ABI. No release or merge.

## Not yet validated / blockers

- Compile GN configuration and binding.cpp against the new V8 tree (including private headers, inspector protocol, debug APIs, handle layouts and snapshot APIs). Fix actual compiler diagnostics; do not blindly alter layout assertions. Review pinned depot_tools and GN flags against upstream DEPS; update if required.
- Existing Zig 0.17 migration is incomplete. Verify C imports, build API, reflection, native dependencies first or in parallel.
- Regenerate all external snapshots with the exact new V8 build/profile. The manifest validates declared metadata and hashes, not independent binary provenance. A snapshot supplied without a prebuilt archive still requires trusted provenance.
- V8 sandbox configuration remains unchanged; a V8 version update alone does not provide Chromium's process sandbox. Review isolation before running untrusted workloads.

## Acceptance

1. Build a fresh V8 archive on Linux x86_64 and macOS arm64; confirm checkout SHA and compile/link the C++ bridge.
2. Generate new snapshots and verify strict archive/snapshot metadata, including rejection of schema-1 or mismatched revisions.
3. Run non-incremental Debug and release build/tests, JS execution, promise/microtasks, isolate/context disposal, workers, inspector/CDP, WebAssembly and lifecycle regressions.
4. Compare existing WPT, benchmark and memory baseline against main. No merge until both Zig and V8 migration gates pass.

Status: version pin and initial build/cache safeguards committed; native compilation, snapshot regeneration and runtime tests are unverified.
