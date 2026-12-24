# Zig 0.17.1 migration

Base: `28717598216e1f083392e5a62f3e35dbd9a33d48` (pre-0.17 migration baseline). The migration is complete on `main`; the first commit retained V8. A separate commit pins V8 15.8.62.87; see [V8 migration](V8_158_MIGRATION.md). Other native dependency versions and package hashes remain unchanged.

## Delivered changes

- Pin Zig 0.17.1 in manifests, IDE settings and CI; use the new optimization tags in the touched build scripts.
- Migrate CLI, snapshot and benchmark passthrough arguments and format step paths; preserve legacy external benchmark and V8 ABI profile names.
- Enable Quality CI on the migration branch. No release tag or deployment is requested.

## Validation

The repository is pinned to Zig 0.17.1 in `build.zig.zon`, `.zigversion`,
VS Code settings, and CI. The current Core validation on macOS arm64 includes:

- `zig build check -Doptimize=Debug -Ddev=true`
- `zig build test -Doptimize=Debug -Ddev=true`
- `zig build -Doptimize=ReleaseSafe`
- bindings and architecture audits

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

For future toolchain changes, compare lifecycle/teardown, DOM/JS binding, network,
CDP, WPT and benchmark baselines against this validated 0.17.1 state. Do not
claim a performance gain without comparable measurements.
