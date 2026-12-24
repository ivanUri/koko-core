# Koko-IDL integration checkpoint

Updated: 2026-12-24

## Repository state

- Core: implementation commit `1d59d67f809e260fa80f1e8a3032077493741516` is pushed to `main`; the source-pinned V8 ABI is now consumed by Core.
- Koko-V8: `main` at `ddc9bd252b762ee3a4db9a9c7b851f6ecd6b5421`, tracking `origin/main`; arbitrary-precision BigInt C/Zig bindings are exposed.
- IDL: `main` at `ebbe624b6539abfda0933bfce3702a4aa34f406d`, tracking `origin/main`.
- Core pin and IDL HEAD match exactly.
- Existing local build cache under the former wrapper path is preserved and excluded from commits; no tracked V8 wrapper source remains in Core.

## Current work

P0 integration gates and a resumable migration ledger are recorded. The executable generated-binding pilot is verified for `KokoIdlSmoke` including arbitrary-precision BigInt, `TextEncoder`, `TextEncoderStream`, `TextDecoder`, `TextDecoderStream`, `URL`, Blob metadata, `Blob.slice`, and File metadata; broad production-surface migration and legacy deletion are not complete.

## Last evidence

- Core ABI/build: clean-source ABI passes in Debug and ReleaseSafe; `webidl-check`, `webidl-bindings-check`, `bindings:check`, and `architecture:check` pass; full suite is `961/961`, `119 skipped`.
- Standalone adapter gate: `node scripts/build-with-v8.mjs --mode=release test-idl` passes against the published real-V8 artifact; the warm run is `0.39s` and links only the V8 ABI, `koko-idl`, and the leaf `WebIDLRuntimeAdapter`, without Core/DOM/Page/network boot.
- Prebuilt V8: release artifact `v0.1.1` from Koko-V8 `ddc9bd2` passes `node scripts/build-with-v8.mjs --mode=release verify`; manifest, wrapper digest, producer commit and checksum are pinned.
- Current batch: `Blob.slice` now uses generated `[Clamp]`/optional conversion and preserves the open-ended `end` contract; `File.name`, `File.lastModified`, and `File.webkitRelativePath` use generated bindings with File brand checking; `KokoIdlSmoke.echoBigInt(bigint)` covers arbitrary-precision positive, negative, zero, and Number-rejection paths through generated bindings and real V8; Blob clamp, Worker/blob URL, URL, and Rust URL regressions remain green; architecture audit has `0 unresolved ownership`.
- IDL: workflow status is `semantic READY`, `conversion DONE`, `IR/codegen/runtime/stability WAITING` with explicit scope notes; workflow test passes and reports `697 PASS / 27 UNTESTED`.
- Compatibility inventory: `1204` total, `17` verified, `1155` unverified, `31` missing, `1` partial.

## Remaining failures/blockers

- Generated-binding ownership/realm teardown evidence is still bounded to call-scoped pilot tests.
- The source-build and release-prebuilt paths consume the canonical Koko V8 dependency. The optional debug prebuilt variant is not published yet; release verification is complete.
- CI confirmation after the merged PR is not available; PR #16 had a stale Format failure while local format passes.
- Full WPT/idlharness runtime evidence is not recorded.
- The standalone leaf currently covers primitive/string/typed-array/BufferSource host conversion; dictionary, sequence/record, union/overload, callback, Promise, and interface-brand semantics remain in the migration queue. The existing Core `WebIDLAdapter` facade remains the production owner for those paths until parity tests justify each cutover.

## Next action

Continue the same long-running migration stream with Blob/File constructor and BufferSource/sequence conversion, or the next numeric conversion slice. Do not split the work into documentation-only checkpoints.
