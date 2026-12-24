# Koko-IDL integration checkpoint

Updated: 2026-12-24

## Repository state

- Core: implementation commit `729f1a70f7b8e517ca3ce8a96ff38d104fae451e` is pushed to `main`; the source-pinned V8 ABI is now consumed by Core.
- Koko-V8: `main` at `ddc9bd252b762ee3a4db9a9c7b851f6ecd6b5421`, tracking `origin/main`; arbitrary-precision BigInt C/Zig bindings are exposed.
- IDL: `main` at `ebbe624b6539abfda0933bfce3702a4aa34f406d`, tracking `origin/main`.
- Core pin and IDL HEAD match exactly.
- Existing local build cache under the former wrapper path is preserved and excluded from commits; no tracked V8 wrapper source remains in Core.

## Current work

P0 integration gates and a resumable migration ledger are recorded. The executable generated-binding pilot is verified for `KokoIdlSmoke` including arbitrary-precision BigInt, `TextEncoder`, `TextEncoderStream`, `TextDecoder`, `TextDecoderStream`, `URL`, and the Blob metadata slice; broad production-surface migration and legacy deletion are not complete.

## Last evidence

- Core ABI/build: clean-source ABI passes in Debug and ReleaseSafe; `webidl-check`, `webidl-bindings-check`, `bindings:check`, and `architecture:check` pass; full suite is `961/961`, `119 skipped`.
- Current batch: `KokoIdlSmoke.echoBigInt(bigint)` covers arbitrary-precision positive, negative, zero, and Number-rejection paths through generated bindings and real V8; Blob clamp, Worker/blob URL, URL, and Rust URL regressions remain green; architecture audit has `0 unresolved ownership`.
- IDL: workflow status is `semantic READY`, `conversion DONE`, `IR/codegen/runtime/stability WAITING` with explicit scope notes; workflow test passes and reports `697 PASS / 27 UNTESTED`.
- Compatibility inventory: `1204` total, `17` verified, `1155` unverified, `31` missing, `1` partial.

## Remaining failures/blockers

- Generated-binding ownership/realm teardown evidence is still bounded to call-scoped pilot tests.
- The source-build path now consumes the canonical Koko V8 dependency; a matching published prebuilt artifact is still required before enabling the new ABI through `build-with-v8`.
- `build-with-v8 --mode=debug verify` fails closed because no matching published debug artifact is pinned; the source ABI is verified, but no prebuilt artifact is claimed.
- CI confirmation after the merged PR is not available; PR #16 had a stale Format failure while local format passes.
- Full WPT/idlharness runtime evidence is not recorded.

## Next action

Continue the same long-running migration stream with the next BufferSource/Blob consumer or numeric conversion slice; publish and pin a matching Koko-V8 prebuilt only after a trusted artifact build and ABI verification. Do not split the work into documentation-only checkpoints.
