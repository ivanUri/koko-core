# Koko-IDL integration checkpoint

Updated: 2026-12-24

## Repository state

- Core: implementation commit `26866418` is pushed to `main`; the current V8 dependency consolidation is in progress.
- IDL: `main` at `7c2aa4ba8c40e6121e610827568621819fb5f3a8`, tracking `origin/main`.
- Core pin and IDL HEAD match exactly.
- Existing local build cache under the former wrapper path is preserved and excluded from commits; no tracked V8 wrapper source remains in Core.

## Current work

P0 integration gates and a resumable migration ledger are recorded. The executable generated-binding pilot is verified for `KokoIdlSmoke`, `TextEncoder`, `TextEncoderStream`, `TextDecoder`, `TextDecoderStream`, `URL`, and the Blob metadata slice; broad production-surface migration and legacy deletion are not complete.

## Last evidence

- Core ABI/build: clean-source ABI, `webidl-check`, and `webidl-bindings-check` pass; full suite is `958/958`, `120 skipped`.
- Current batch: Blob generated `size`/`type` accessors pass real V8 brand and value checks; Blob clamp, Worker/blob URL, URL, and Rust URL regressions remain green; architecture audit has `0 unresolved ownership`.
- IDL: workflow status is `semantic READY`, `conversion DONE`, `IR/codegen/runtime/stability WAITING` with explicit scope notes; workflow test passes and reports `697 PASS / 27 UNTESTED`.
- Compatibility inventory: `1204` total, `17` verified, `1155` unverified, `31` missing, `1` partial.

## Remaining failures/blockers

- Generated-binding ownership/realm teardown evidence is still bounded to call-scoped pilot tests.
- The source-build path now consumes the canonical Koko V8 dependency; a matching published prebuilt artifact is still required before enabling the new ABI through `build-with-v8`.
- CI confirmation after the merged PR is not available; PR #16 had a stale Format failure while local format passes.
- Full WPT/idlharness runtime evidence is not recorded.

## Next action

Continue the same long-running migration stream with Blob/File conversion once the pinned BufferSource capability is available, or the next production Web API consumer; do not split the work into documentation-only checkpoints. Update the ledger only after the implementation batch and final verification are complete.
