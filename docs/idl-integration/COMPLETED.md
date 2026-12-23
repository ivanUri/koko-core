# Completed Koko-IDL integration work

## CORE-IDL-001..008 — PR #16 and executable ABI pilot

- Commit: `ad676abd` (`merge: integrate koko-idl ABI bindings`); [PR #16](https://github.com/ivanUri/koko-core/pull/16) is `MERGED` into `main`.
- Pin: `koko-idl` commit `7c2aa4ba8c40e6121e610827568621819fb5f3a8`, package hash `koko_idl-0.1.0-En5Asn_2GgDwNB6yVlyYCJHdsia3q8XBM_6BttQ3k7hC` in `build.zig.zon`.
- ABI gate: `zig build webidl-check -Doptimize=Debug` → `valid (3 symbols, 2 interfaces, 1 dictionaries, 0 enums)`.
- Generated ABI gate: `zig build webidl-bindings-check -Doptimize=Debug` and `bash scripts/check-webidl-abi.sh` pass in Debug and ReleaseSafe; generated fixture test is `1/1` in each mode.
- Core build/runtime: `zig build test` on `ad676abd` → `953 of 953 tests passed`, `124 tests skipped`.
- Real V8 regressions passed: `KokoIdlSmoke` generated constructor/method/attribute/brand path and `TextEncoder` generated constructor/USVString/Uint8Array/exception path. Sources: `src/core/webapi/KokoIdlSmoke.zig:228`, `src/core/webapi/encoding/TextEncoder.zig`.
- Brand ordering evidence: generated binding pilot validates receiver brand before argument conversion; this is bounded to the tested generated surfaces.
- Formatting: `zig build fmt` pass.
- Core checks: `npm run compatibility:test` → `74 pass, 0 fail`; `npm run bindings:check` and `npm run bindings:verify` → `31 approved declarations, 0 changed`; `npm run architecture:audit` → `631 files`, `0 unresolved ownership`, `3 existing boundary violations`.

## Standalone IDL checkpoint

- Commit: `7c2aa4b` (`fix(semantic): keep primary lookup API stable`), fast-forwarded from `origin/main` on 2026-12-23.
- Commands: `python3 conformance/workflow.py next`, `status`, `test`; `zig fmt src`; `zig build`; `zig build test`; example CLI commands are documented in `README.md` and the CLI source was inspected.
- Results: parser/reference corpus passed; conversion, strings, runtime, composite, semantic, IR and codegen suites passed. Workflow inventory reports `697 PASS / 27 UNTESTED`, `strict_ready=false`.
- Scope note: this verifies the IDL compiler/runtime-neutral contract at the current checkpoint; it does not prove complete WebIDL or browser behavior.

## Existing inventory/evidence checks

- `compatibility/reports/spa-core/report.json` (generated `2026-12-18T09:50:29.821Z`) has `1204` entries: `17 IMPLEMENTED_VERIFIED`, `1155 IMPLEMENTED_UNVERIFIED`, `31 MISSING`, `1 PARTIAL`; `17` entries have `PASS` binding/behavior/TESTED coverage.
- No legacy parser, converter, or generator was deleted in this checkpoint. Deletion is intentionally deferred until caller, ownership, and regression evidence exists.

Evidence: `evidence/compiler/p0-gates.md`, `evidence/bindings/live-v8.md`, `evidence/runtime/spa-inventory.md`.
