# Koko-IDL integration checkpoint

Updated: 2026-12-23

## Repository state

- Core: `main` at `b93e40ca` (`docs(webidl): add resumable integration ledger`), tracking `origin/main`; implementation baseline is `ad676abd`.
- IDL: `main` at `7c2aa4ba8c40e6121e610827568621819fb5f3a8`, tracking `origin/main`.
- Core pin and IDL HEAD match exactly.
- Existing untracked artifact: `koko-core/vendor/v8-wrapper/zig-pkg/`; preserved and excluded from commits.

## Current work

P0 integration gates and a resumable migration ledger are recorded. The executable generated-binding pilot is verified for `KokoIdlSmoke` and `TextEncoder`; broad production-surface migration and legacy deletion are not complete.

## Last evidence

- Core ABI/build: `webidl-check`, `webidl-bindings-check`, full `zig build test` all pass; full suite is `953/953`, `124 skipped`.
- IDL: workflow status is `semantic READY`, `conversion DONE`, `IR/codegen/runtime/stability WAITING` with explicit scope notes; workflow test passes and reports `697 PASS / 27 UNTESTED`.
- Compatibility inventory: `1204` total, `17` verified, `1155` unverified, `31` missing, `1` partial.

## Remaining failures/blockers

- Generated-binding ownership/realm teardown evidence is still bounded to call-scoped pilot tests.
- Pinned V8 wrapper does not expose detached/resizable ArrayBuffer queries.
- CI confirmation after the merged PR is not available; PR #16 had a stale Format failure while local format passes.
- Full WPT/idlharness runtime evidence is not recorded.

## Next action

Select one narrow real API slice (dictionary or string/ByteString consumer), read all callers, add an independent regression, migrate through the IDL descriptor path, run focused Core/V8 and IDL tests, then update the four ledger files before any deletion.
