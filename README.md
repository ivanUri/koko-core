<div align="center">

# Koko Core

### A lightweight browser runtime built for AI agents

**Zig + V8 · Headless execution · CDP · MCP · Browser automation**

[![Sponsor](https://img.shields.io/badge/Sponsor-GitHub%20Sponsors-EA4AAA?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/ivanUri)
[![SDK](https://img.shields.io/badge/TypeScript-Koko%20SDK-3178C6)](https://github.com/ivanUri/koko-sdk)
[![Observatory](https://img.shields.io/badge/Explore-Koko%20Observatory-5B5BD6)](https://github.com/ivanUri/koko-observatory)

</div>

---

Koko is an **AI-first, programmable headless browser runtime** for agents, crawling, testing, and web automation. Instead of wrapping a full Chromium installation, Koko builds a focused execution stack around **Zig, V8, DOM/Web APIs, networking, and automation protocols**.

> **Project status:** Active development. Koko is not a drop-in replacement for Chromium; web compatibility and supported APIs vary by site. Check current behavior before production use.

## Why Koko?

AI-driven workflows often need to navigate pages, execute JavaScript, extract content, and inspect runtime behavior—not render a complete desktop browser. Koko explores a more focused foundation for those workloads:

- **Programmable execution:** CLI, server mode, CDP-compatible control, and MCP-oriented integrations.
- **Runtime ownership:** Explicit browser lifecycle, navigation ordering, execution realms, and teardown.
- **Agent-friendly extraction:** Structured page data and semantic interfaces through the companion SDK.
- **Observability:** Instrumentation and telemetry for understanding browser execution.
- **Performance research:** Reproducible local benchmarks against Chromium, without claiming universal speedups.

## Quick start

### Build from source

This experimental migration branch targets **Zig 0.17.1** (not yet build-validated), V8, libcurl, and a Rust toolchain for required dependencies. See the build configuration for platform-specific prerequisites.

```bash
git clone https://github.com/ivanUri/koko-core.git
cd koko-core
zig build
```

### Start the CDP-compatible server

```bash
zig build run -- serve --host 127.0.0.1 --port 9222
```

### Fetch a page

```bash
./zig-out/bin/koko fetch https://example.com
```

### macOS / Homebrew

```bash
brew tap ivanUri/tap
brew install koko
koko serve --host 127.0.0.1 --port 9222
```

See [Homebrew notes](docs/homebrew.md) for distribution details.

## Run MCP safely

Stdio is the default MCP transport:

```bash
zig build run -- mcp
```

For HTTP transport, Koko exposes `POST /mcp` on loopback by default:

```bash
zig build run -- mcp --host 127.0.0.1 --port 9223
```

Any non-loopback HTTP listener must use a bearer token. Never place an
unauthenticated browser-control MCP endpoint on a LAN or public interface:

```bash
zig build run -- mcp --host 0.0.0.0 --port 9223 --auth-token "$KOKO_MCP_TOKEN"
```

MCP tool metadata marks inspection operations as read-only and navigation,
evaluation, and other externally-effectful actions for client confirmation.

## Automate with Koko SDK

The [Koko SDK](https://github.com/ivanUri/koko-sdk) provides a TypeScript client for Koko's CDP endpoint.

```ts
import { Browser } from "koko-sdk";

const browser = await Browser.connect("http://127.0.0.1:9222");
const page = await browser.newPage();

await page.goto("https://example.com", { waitUntil: "domcontentloaded" });
console.log(await page.title());
console.log(await page.content());

await browser.close();
```

See the SDK repository for installation, agent APIs, launch profiles, and compatibility caveats.

## Architecture

The four standalone Koko libraries are pinned and exposed through the core
integration surface; see [docs/INTEGRATED_LIBRARIES.md](docs/INTEGRATED_LIBRARIES.md)
for the module boundaries and usage examples.

```text
          AI agents / automation clients
                       |
                 CDP / MCP / CLI
                       |
                 Koko runtime
          lifecycle · network · storage
                       |
             DOM · Web APIs · V8
                       |
                  Zig core
```

### Scale boundaries

Koko currently assigns one CDP connection to one blocking worker and one V8
isolate/browser worker. This keeps lifecycle and realm ownership simple, but
the isolate boundary is the dominant virtual-memory cost when many sites run
in parallel. The server bounds native worker stacks, times out idle handshakes,
and recycles V8 heap pressure at sequential BrowserContext boundaries.

The server also separates `--cdp-max-connections` (upgraded sessions) from
`--cdp-max-pending-connections` (sockets still completing the WebSocket
handshake), so a handshake burst cannot consume the upgraded-session/V8 worker quota.
Pending sockets are multiplexed by a transport-only handshake coordinator and
are handed off to a full CDP/V8 worker only after upgrade; this keeps high
pending-socket VMS close to the socket/coordination cost instead of reserving
one native worker per socket.

Admission also maintains process-wide RSS/VMS samples and counters. Use
`--resource-max-rss` and `--resource-max-vms` to reject new CDP workers when
the current process budget is exceeded; both are disabled by default because
the safe budget depends on the host/container limit. These budgets complement
the connection-count limits and are evaluated before a pending handshake is
promoted to a full V8 worker.

The HTTP easy-handle pool is lazy: capacity is reserved at startup, while curl
handles are created only when transfers arrive. This reduces cold-start and
idle-server cost; the first request pays handle creation. For high-isolate
density, source V8 builds can compare pointer-compression ON/OFF explicitly:
ON is generally lower RSS and browser-like, while OFF currently reserves less
virtual address space per Koko worker. Use the deterministic scale and
heavy-site lanes documented in bench/README.md before selecting a deployment
profile.

When reusing a prebuilt V8 archive, keep the archive, snapshot, and Koko flag
on the same profile. For example:

```bash
# pointer compression ON: lower RSS, higher per-isolate VMS
zig build -Doptimize=fast \
  -Dprebuilt_v8_path=.koko-cache/v8-on/obj/zig/libc_v8.a \
  -Dsnapshot_path=.koko-cache/snapshot-v8pc-on.bin \
  -Dv8_enable_pointer_compression=true

# pointer compression OFF: lower VMS at high site density
zig build -Doptimize=fast \
  -Dprebuilt_v8_path=.koko-cache/v8-off/obj/zig/libc_v8.a \
  -Dsnapshot_path=.koko-cache/snapshot-v8pc-off.bin \
  -Dv8_enable_pointer_compression=false
```

For archives in a source V8 `out/...` tree, the build checks `args.gn` and
fails early if the selected pointer-compression profile does not match. Bare
release archives have no portable profile metadata, so the explicit flag and
matching snapshot must be supplied by the release pipeline.



## Fast local development builds

The default build still uses the selected Core optimization mode for native
dependencies and the existing Cargo build path. The new options are opt-in.
This branch targets Zig 0.17.1. The migration is incomplete until the native
build and regression gates pass; see [the migration checklist](ZIG_017_MIGRATION.md).

```bash
# Warm dependency artifacts without compiling the Koko CLI.
zig build deps -Ddev=true -Doptimize=debug --summary all

# Rebuild just the CLI, using the same release dependency profile.
zig build dev -Ddev=true -Doptimize=debug
# Equivalent convenience wrapper:
node scripts/dev-build.mjs

# Compile only the named regression group and required test lifecycle/imports.
zig build test -Ddev=true -Doptimize=debug \
  -Dtest-filter="InputController: local iframe" -fno-incremental

# The native JS test runner uses those focused build options by default.
node labs/test-iframe-click.js --debug
# Compare with the original dependency build configuration:
node labs/test-iframe-click.js --debug --standard

# Final verification: non-incremental, all tests, actual release configuration.
zig build test -Doptimize=safe -fno-incremental
zig build -Doptimize=fast -fno-incremental
```

### Dependency and cache policy

| Option | Behavior |
| --- | --- |
| `-Ddev=true` | Defaults native dependencies to ReleaseFast (unless sanitizer options require the normal mode) and enables persistent Cargo. Core remains in the selected optimization mode. |
| `-Ddeps-optimize=fast` | Explicitly select the native dependency optimization profile independently. |
| `-Dpersistent-cargo=true` | Use Cargo's fingerprinted cache under `.koko-cache/cargo-layout/`; requires Node.js 18+ and the Rust toolchain. Currently accepts matching native OS/architecture/ABI only. |
| `-Dtest-filter=substring` | Compile matching named tests plus lifecycle hooks and anonymous import tests; apply the same runtime filter. No matching named test is a failure. |
| `-Dstrict-prebuilt-v8=true` | Verify the trusted-producer V8 ABI manifest and artifact SHA-256 hashes before compiling. Requires Node.js. |

The first persistent Cargo build populates its own cache and may be slower
than a warm legacy build. Subsequent edits reuse compiled Rust dependencies,
and an unchanged output archive is not recopied. Rust compiler identity and
Rust flags are separated in the persistent cache; Cargo validates its own
source/dependency fingerprints. Do not delete `.zig-cache/`, `.koko-cache/`,
or the global Zig/Cargo caches on every edit. Native C files compiled directly
into the Core module still follow the Core configuration.

### Experimental incremental feedback

```bash
# Ordinary watch mode, no incremental compiler.
node scripts/dev-build.mjs --watch

# Experimental: persistent watch process, isolated build cache/install prefix.
node scripts/dev-build.mjs --incremental
```

Incremental compilation remains experimental for Koko. This workflow is
explicitly opt-in and is for edit/compile feedback only, not release validation,
performance measurements, or the native regression gate. Exit the watch and
run the standard non-incremental test before trusting behavior. The incremental
CLI is installed under `.koko-cache/incremental-install/`, not `zig-out/`.
LLVM object emission and final linking may still dominate rebuild time.

### Koko V8 binary distribution (experimental)

The standalone [koko-v8](https://github.com/ivanUri/koko-v8) repository builds the exact wrapper and packages native archives. Once its first tested release is published and the producer commit in `scripts/koko-v8-lock.json` matches, use:

```sh
node scripts/build-with-v8.mjs verify
node scripts/build-with-v8.mjs dev
node scripts/build-with-v8.mjs test
```

The command downloads only the pinned release profile, verifies the checksum, canonical Koko V8 source identity, version, revision, producer commit and ABI fields, then links the archive through the existing strict prebuilt path. The pinned experimental v0.1.0 release currently supports macOS ARM64 release only; the command rejects unpublished profiles. `verify` downloads and checks the binary without compiling Core. Ordinary `zig build` uses the same pinned `koko-v8` source dependency. The lock must be updated together with any ABI-changing Koko V8 release. No external snapshot or sanitizer profile is distributed yet.

### Verified prebuilt V8

This migration branch pins V8 15.8.62.87. Rebuild V8 archives and regenerate
snapshots from that revision; do not reuse 14.0.365.4 artifacts. See
[V8 migration status](V8_158_MIGRATION.md).

For artifacts from a trusted producer, record the real build profile once at
production time. Example for an Apple Silicon release archive with matching
external snapshot and pointer compression on:

```bash
node scripts/v8-prebuilt-profile.mjs record \
  /path/to/libc_v8.a /path/to/snapshot.bin \
  macos aarch64 ReleaseFast true false false

zig build dev -Ddev=true -Doptimize=debug \
  -Dprebuilt_v8_path=/path/to/libc_v8.a \
  -Dsnapshot_path=/path/to/snapshot.bin \
  -Dv8_enable_pointer_compression=true \
  -Dstrict-prebuilt-v8=true
```

Use `-` as the snapshot argument only when no external snapshot is selected.
The manifest checks the pinned V8 version, target OS/arch, debug ABI profile,
pointer compression, sanitizer/sandbox configuration and archive/snapshot
hashes. It binds the producer's declared metadata to bytes; it is not a
signature or an independent binary ABI inspector. Never generate metadata for
an archive whose origin/profile you do not know. Strict verification is now
the default for supplied archives; `-Dstrict-prebuilt-v8=false` is an explicit,
unsafe opt-out for controlled debugging only. Old schema-1 manifests are rejected.

### Measure build performance

Use the same compiler, target, flags and cache state when comparing timings:

```bash
time zig build test -Ddev=true -Doptimize=debug \
  -Dtest-filter="InputController: local iframe" --summary all
# Repeat unchanged, then repeat after a small Zig-only edit.
```

Compare warm no-change and edited-source runs separately; do not compare a
cold dependency build to a warm build or interpret a focused test as a full
test-suite pass.


Repository structure:

```text
src/
  core/        DOM, parsing, JS bindings, Web APIs
  runtime/     Lifecycle, network, storage, telemetry
  protocols/   CDP and MCP implementations
  adapters/    CLI and server entry points
  public/      Public API surface
  support/     Shared utilities
  testing/     Test infrastructure
knowledge/     Architecture notes and investigations
```

## Performance and reproducibility

Koko includes a local benchmark harness comparing direct CDP runs with Chromium on deterministic fixtures. Workloads include startup-to-first-document, navigation to `DOMContentLoaded`, session lifecycle, and idle process-tree memory.

```bash
zig build benchmark -Doptimize=fast -- --quick
zig build benchmark -Doptimize=fast -- --suite navigation --iterations 30
zig build benchmark -Doptimize=fast -- --baseline all
```

Read [benchmark methodology](bench/README.md) before interpreting results. Performance depends on workload, platform, compatibility requirements, and measurement conditions.

## Current development focus

- Browser lifecycle and navigation correctness
- Realm isolation and execution-context stability
- CDP consistency and MCP integration
- Multi-session execution architecture
- Web API compatibility and agent-oriented extraction
- Test coverage, reproducibility, and runtime observability

## Koko ecosystem

| Project | Role |
| --- | --- |
| [Koko Core](https://github.com/ivanUri/koko-core) | Zig + V8 browser runtime and automation infrastructure |
| [Koko SDK](https://github.com/ivanUri/koko-sdk) | TypeScript automation, extraction, and agent APIs |
| [Koko Observatory](https://github.com/ivanUri/koko-observatory) | Runtime telemetry, network inspection, and execution visualization |

## Contributing

Issues with **minimal reproductions**, compatibility reports, benchmark methodology feedback, and focused pull requests are welcome. Include your OS, Zig version, reproduction steps, and expected/actual behavior.

## License and acknowledgements

See [LICENSE](LICENSE) and [LICENSING.md](LICENSING.md). Koko builds on work from the broader open-source browser and JavaScript engine ecosystem.

---

<div align="center">

**Building browser infrastructure for the AI era.**

[Explore the SDK](https://github.com/ivanUri/koko-sdk) · [Explore Observatory](https://github.com/ivanUri/koko-observatory) · [Sponsor development](https://github.com/sponsors/ivanUri)

</div>
