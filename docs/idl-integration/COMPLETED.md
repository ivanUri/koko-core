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

## CORE-IDL-805 — TextEncoderStream generated binding slice

- Commits: `2a153b0b` (clean pinned-source ABI gate), `b5a34dfa` (generated `TextEncoderStream` binding).
- Clean-source ABI gate: `ZIG=/opt/homebrew/bin/zig /bin/bash scripts/check-webidl-abi.sh` fetched the pinned package into an isolated cache; generated ABI test passed `1/1` in Debug and ReleaseSafe.
- Generated contract: `compatibility/fixtures/webidl/koko-idl-smoke.idl` includes the `TextEncoderStream` attributes and stream interface references; `webidl-check` and `webidl-bindings-check` pass.
- Real V8 regression: `text_encoder_stream_generated_binding.html` passed constructor, `encoding`, interface results, forged-receiver brand rejection, UTF-8 transform output, and stream completion.
- Legacy removed: `TextEncoderStream.JsApi` no longer uses legacy bridge constructor/property/accessor helpers. `WebIDLAdapter` maps IDL interface results back to V8 without duplicating WebIDL semantics.
- Verification: full native suite `954/954` passed with `123` skipped; `npm run architecture:audit` reports `0 unresolved ownership` and the existing `3 boundary violations`.

This is a verified member-level slice only; the broader `CORE-IDL-805..807` group remains in `CHECKLIST.md` until its other interfaces and lifecycle evidence are complete.

## CORE-IDL-805 — TextDecoderStream generated binding slice

- Commit: `e2e26bab` (`feat(webidl): migrate TextDecoderStream to generated bindings`).
- Generated contract: `compatibility/fixtures/webidl/koko-idl-smoke.idl` now describes the decoder stream constructor, boolean attributes, and stream interface attributes.
- Real V8 regression: `text_decoder_stream_generated_binding.html` passed generated construction, `encoding`/`fatal`/`ignoreBOM`, interface results, forged-receiver brand rejection, UTF-8 decoding, and stream completion.
- Legacy removed: `TextDecoderStream.JsApi` no longer uses the legacy bridge constructor/property/accessor helpers.
- Verification: clean-source ABI gate passed `1/1` in Debug and ReleaseSafe; full native suite passed `955/955` with `122` skipped; architecture audit reports `0 unresolved ownership`.

This slice intentionally covers the current zero-argument runtime surface. The broader decoder constructor/options and full `CORE-IDL-805..807` group remain open in `CHECKLIST.md`.

## CORE-IDL-805 — TextDecoder generated binding slice

- Commit: `2471360f` (`feat(webidl): migrate TextDecoder to generated bindings`).
- Generated contract: `TextDecoder` constructor, option dictionaries, DOMString/USVString, Uint8Array input, and dictionary defaults are generated from the fixture IDL.
- Real V8 regression: `text_decoder_generated_binding.html` passed constructor attributes, UTF-8 decode, streaming decode, and forged-receiver brand rejection.
- Legacy removed: `TextDecoder.JsApi` no longer uses legacy bridge constructor/function/accessor conversion helpers; pointer ownership remains through the existing Core finalizer contract.
- Verification: `webidl-check`, `webidl-bindings-check`, clean-source ABI gate `1/1`, and full native suite `956/956` passed with `121` skipped.

This is a verified member-level slice; the broader `CORE-IDL-805..807` group remains open in `CHECKLIST.md`.

## CORE-IDL-805 — URL generated binding slice

- Commit: `625ad7bd` (`feat(webidl): migrate URL to generated bindings`).
- Generated contract: `URL`, `URLSearchParams`, URL component attributes, static `canParse`/`parse`, object URL methods, stringifier, and `toJSON` are declared in the fixture IDL.
- Real V8 regression: `url_generated_binding.html` passed construction, component accessors/setters, `searchParams`, stringification, JSON conversion, static parsing, forged-receiver brand rejection, and object URL paths.
- Semantics covered: explicit optional-base presence is preserved, generated static receiver dispatch uses the host `undefined` value, and generated `undefined` results map back to V8 correctly.
- Legacy removed: `URL.JsApi` no longer declares legacy bridge constructor/function/accessor paths; V8 adapter and resource ownership remain host-owned.
- Verification: `webidl-check`, `webidl-bindings-check`, clean-source ABI gate `1/1` in Debug and ReleaseSafe, URL/Worker/Rust URL focused tests, and full native suite `957/957` passed with `120` skipped; architecture audit reports `0 unresolved ownership`.

This is a verified member-level slice; the broader production WebIDL migration and legacy deletion remain open in `CHECKLIST.md`.

## CORE-IDL-805 — File generated metadata binding slice

- Generated contract: `File.name` (`DOMString`), `File.lastModified` (`long long`), and `File.webkitRelativePath` (`USVString`) are declared in the Koko-IDL fixture with `File : Blob` inheritance.
- Production migration: `File.JsApi` now dispatches these three accessors through Koko-IDL generated bindings; native getters retain Core-owned `File` state and the generated path performs receiver brand checking before dispatch.
- Real V8 regression: `blob_file_generated_binding.html` covers all three values and rejects a forged `File.name` receiver.
- Verification: `webidl-check`, `webidl-bindings-check`, `bindings:check`, `bindings:verify`, `architecture:check`, `git diff --check`, and the prebuilt-V8 native suite passed `961/961` with `119` skipped.

This closes only the File metadata members. File construction, BlobPart/sequence conversion, and FileReader remain open in `CHECKLIST.md`.

## CORE-IDL-805 — Blob.slice generated binding slice

- Generated contract: `Blob.slice` now comes from the Koko-IDL fixture with `[Clamp]` integer parameters, optional/default arguments, and a DOMString content type.
- Production migration: the generated dispatch performs Blob brand checking and IDL conversion; Core retains byte-range calculation, MIME validation, arena ownership, and result object creation.
- Semantics covered: omitted `end` and explicit `undefined` both preserve the Blob algorithm's open-ended range, while `start`/`end` coercion and original user exceptions remain covered by the existing clamp regression.
- Verification: `webidl-check`, `webidl-bindings-check`, and the prebuilt-V8 native suite passed `961/961` with `119` skipped; the regression also rejects a forged receiver.

This closes only the `slice` member. Blob constructor parts, BufferSource/sequence conversion, stream/promise methods, and FileReader remain open in `CHECKLIST.md`.

## CORE-IDL-009 — standalone V8 WebIDL adapter gate

- Build target: `zig build test-idl`, exposed through `node scripts/build-with-v8.mjs --mode=release test-idl`.
- The target creates a minimal real-V8 platform/isolate/context and exercises `WebIDLRuntimeAdapter` with `koko-idl`'s binding ABI for JavaScript type classification, numeric conversion, DOMString UTF-16 conversion, numeric round-trip, and Uint8Array snapshot conversion.
- The artifact does not import the Core facade, DOM, Page, layout, networking, or generated browser registry. Call-scoped allocations are owned by an arena and the V8 array-buffer allocator is released by the test runtime.
- Verification: `test-idl` passed with the pinned V8 `v0.1.1` release artifact; warm execution was `0.39s`.

This is a focused host-capability gate, not completion of composite WebIDL migration. Dictionary/sequence/union/interface/callback/Promise parity and production cutover remain open in `CHECKLIST.md`.

## CORE-IDL-805 — Blob generated metadata binding slice

- Commit: `57dd270d` (`feat(webidl): migrate Blob metadata bindings`).
- Generated contract: `Blob.size` (`unsigned long long`) and `Blob.type` (`DOMString`) are declared in the fixture IDL.
- Real V8 regression: `blob_file_generated_binding.html` passed generated size/type accessors and forged-receiver brand rejection; existing Blob integer coercion and Worker/blob URL regressions remain green.
- Legacy removed: `Blob.JsApi` no longer uses legacy bridge accessors for `size` and `type`; the constructor, byte-part conversion, stream/promise methods, and resource ownership remain host-owned because BlobPart/BufferSource sequence conversion is still blocked.
- Verification: `webidl-check`, `webidl-bindings-check`, clean-source ABI gate `1/1` in Debug and ReleaseSafe, full native suite `958/958` with `120` skipped, and architecture audit with `0 unresolved ownership`.

This is a verified member-level slice; Blob constructor/method migration and the broader `CORE-IDL-805..807` group remain open in `CHECKLIST.md`.

## CORE-IDL — arbitrary-precision BigInt host capability

- Core commit: `729f1a70` (`feat(webidl): add arbitrary precision BigInt host binding`), pushed to `main`.
- Koko-V8 commit: `ddc9bd2` (`Expose arbitrary precision BigInt through V8 ABI`), pushed to `main`.
- Host contract: Core converts V8 BigInt words into owned `koko-idl` limbs using the environment allocator and reconstructs BigInt with V8 `NewFromWords`; native values have one release owner on the generated binding path.
- Generated contract: `compatibility/fixtures/webidl/koko-idl-smoke.idl` declares `bigint echoBigInt(bigint value)`.
- Real V8 regression: `koko_idl_generated_binding.html` covers a large positive value, a negative value, zero canonicalization, and Number rejection.
- Verification: focused generated-binding test passed; clean-source ABI gate passed in Debug and ReleaseSafe; full native suite passed `961/961` with `119` skipped; `webidl-check`, `webidl-bindings-check`, `bindings:check`, `architecture:check`, and `git diff --check` passed.

This is a bounded host-capability and smoke-surface slice. It does not close the broader numeric conversion, composite, or production API migration items in `CHECKLIST.md`.

## Koko-V8 prebuilt release for the new ABI

- Release: [`v0.1.1`](https://github.com/ivanUri/koko-v8/releases/tag/v0.1.1), published from Koko-V8 commit `ddc9bd252b762ee3a4db9a9c7b851f6ecd6b5421`.
- Asset: `koko-v8-macos-aarch64-release.tar.xz`; SHA-256 `55a082baa789eaa20ebba26a245b959d9f98c20d550cb76d8301856953cbb55e`.
- ABI identity: V8 `15.8.62.87`, Zig `0.17.1`, wrapper SHA `f2d6c81285bcfe989a0c00efd052b1fff32b5c119d2caf45c2517dd76a5b61ab`, pointer compression enabled, sandbox/sanitizers disabled.
- Core verification: `node scripts/build-with-v8.mjs --mode=release verify` passed after downloading the published release and validating the archive manifest/checksum.

The debug prebuilt profile is intentionally not claimed in this checkpoint; the release profile is the supported published artifact currently pinned by Core.
