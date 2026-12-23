# Compiler and ABI gate evidence

Date: 2026-12-23

Core commit: `ad676abd`
IDL commit: `7c2aa4ba8c40e6121e610827568621819fb5f3a8`

| Command | Result |
|---|---|
| `zig build webidl-check -Doptimize=Debug` | PASS — `valid (3 symbols, 2 interfaces, 1 dictionaries, 0 enums)` |
| `zig build webidl-bindings-check -Doptimize=Debug` | PASS — generated ABI fixture `1/1` |
| `bash scripts/check-webidl-abi.sh` | PASS — Debug and ReleaseSafe generated ABI fixture |
| `zig build test` | PASS — `953 of 953 tests passed`, `124 tests skipped` |
| `zig build fmt` | PASS |
| `npm run compatibility:test` | PASS — `74 pass, 0 fail` |
| `npm run bindings:check` | PASS — `31 approved declarations`, `0 files changed` |
| `npm run bindings:verify` | PASS — `31 approved declarations`, `0 files changed` |
| `npm run architecture:audit` | PASS — `0 unresolved ownership`, `3 existing boundary violations` |

The ABI gate is independent of live V8. The full Core suite is the live macOS V8 evidence for this checkout.
