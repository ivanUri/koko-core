# Koko-IDL integration checkpoint

Updated: 2026-12-23

## Repository state

- Core: `main` at `1cdd4af4` (`docs(webidl): checkpoint TextEncoderStream migration`), tracking `origin/main`; implementation commits `2a153b0b` and `b5a34dfa` are included.
- IDL: `main` at `7c2aa4ba8c40e6121e610827568621819fb5f3a8`, tracking `origin/main`.
- Core pin and IDL HEAD match exactly.
- Existing untracked artifact: `koko-core/vendor/v8-wrapper/zig-pkg/`; preserved and excluded from commits.

## Current work

P0 integration gates and a resumable migration ledger are recorded. The executable generated-binding pilot is verified for `KokoIdlSmoke`, `TextEncoder`, and the `TextEncoderStream` member slice; broad production-surface migration and legacy deletion are not complete.

## Last evidence

- Core ABI/build: clean-source ABI, `webidl-check`, and `webidl-bindings-check` pass; full suite is `954/954`, `123 skipped`.
- Current batch: `TextEncoderStream` focused V8 regression passes constructor, interface results, brand rejection, UTF-8 output, and stream completion; `npm run architecture:audit` has `0 unresolved ownership`.
- IDL: workflow status is `semantic READY`, `conversion DONE`, `IR/codegen/runtime/stability WAITING` with explicit scope notes; workflow test passes and reports `697 PASS / 27 UNTESTED`.
- Compatibility inventory: `1204` total, `17` verified, `1155` unverified, `31` missing, `1` partial.

## Remaining failures/blockers

- Generated-binding ownership/realm teardown evidence is still bounded to call-scoped pilot tests.
- Pinned V8 wrapper does not expose detached/resizable ArrayBuffer queries.
- CI confirmation after the merged PR is not available; PR #16 had a stale Format failure while local format passes.
- Full WPT/idlharness runtime evidence is not recorded.

## Next action

Select one narrow real API slice (dictionary or string/ByteString consumer), read all callers, add an independent regression, migrate through the IDL descriptor path, run focused Core/V8 and IDL tests, then update the four ledger files before any deletion.
