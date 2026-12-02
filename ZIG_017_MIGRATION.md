# Zig 0.17.1 migration (experimental)

Base: `28717598216e1f083392e5a62f3e35dbd9a33d48` (Zig 0.16.0). Do not merge until validation passes. The first commit retained V8. A separate commit on this branch now pins V8 15.8.62.87 at the user's request; see [V8 migration](V8_158_MIGRATION.md). Other native dependency versions and package hashes remain unchanged.

## Initial changes

- Pin Zig 0.17.1 in manifests, IDE settings and CI; use the new optimization tags in the touched build scripts.
- Migrate CLI, snapshot and benchmark passthrough arguments and format step paths; preserve legacy external benchmark and V8 ABI profile names.
- Enable Quality CI on the migration branch. No release tag or deployment is requested.

## Remaining migration blockers (not build-validated)

- Replace removed `@cImport` with build-generated C bindings, preserving include paths, macro definitions, target and native linkage. Pin the official translate-c package using `zig fetch --save git+https://codeberg.org/ziglang/translate-c#zig-0.17.x`; record the resolved immutable package hash. Audit libcurl, zlib, idn2, SQLite, TLS, nghttp2 and WebRTC/SCTP callers. BoringSSL's existing translate step also needs review.
- Port remaining build APIs (`b.build_root`, LazyPath access, V8 configuration-time filesystem reads and cache dependencies). Do not reuse stale ABI manifests or silently change native build profiles. Audit all remaining CLI scripts for old optimization names.
- Audit reflection in JS bindings (`@typeInfo` field_names/field_types/field_attrs); fix removed syntax and audit `@hasDecl` visibility, `@bitCast` layout/endianness and native ABI assumptions; do not perform blanket replacements of casts.
- Review allocator API and migrate DebugAllocator only with dedicated lifetime tests; keep incremental compilation opt-in.

## Acceptance gates

Run with Zig 0.17.1 and matching native artifacts on Linux x86_64 (including WSL) and macOS arm64:

```sh
zig version
zig fmt --check src build.zig build.zig.zon
zig build --help
zig build deps -Ddev=true -Doptimize=debug
zig build check -Doptimize=debug -fno-incremental
zig build test -Doptimize=debug -fno-incremental
zig build test -Doptimize=safe -fno-incremental
zig build -Doptimize=fast -fno-incremental
zig build benchmark -Doptimize=fast -- --quick
```

Also run existing lifecycle/teardown, DOM/JS binding, network, CDP, WPT and benchmark baselines against the unchanged 0.16.0 branch. Compare failures, peak RSS, cold/warm build times, crawl throughput and ABI profile verification. Do not claim a performance gain without comparable measurements.

Current status: source/configuration migration started; build, unit tests and runtime compatibility not yet verified.
