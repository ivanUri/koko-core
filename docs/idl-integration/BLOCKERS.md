# Koko-IDL integration blockers

## BLOCKED — broad migration is not verified

- Evidence: `compatibility/reports/spa-core/report.json` has `1155 IMPLEMENTED_UNVERIFIED`, `31 MISSING`, and `1 PARTIAL` out of `1204` entries; only `17` are `IMPLEMENTED_VERIFIED`.
- Resolution: migrate API groups in small slices and add runtime/descriptor/WPT evidence per interface/member. Do not lower the baseline or mark presence as behavior verification.

## BLOCKED — detached/resizable BufferSource host capability

- Evidence: the pinned V8 wrapper does not expose detached/resizable ArrayBuffer queries; the open capability work is tracked in `CHECKLIST.md`.
- Resolution: add the capability at the correct V8 abstraction and test it against the pinned artifact, or keep related work explicitly blocked. Do not assume a buffer is attached/non-resizable.

## BLOCKED — CI confirmation for merged PR

- Evidence: PR #16 is merged; its recorded checks included a Format failure, while local `zig build fmt` passes. No new post-merge workflow run is recorded in this checkpoint.
- Resolution: obtain a successful workflow run for `ad676abd` or record the concrete CI failure and fix it.

## BLOCKED — browser conformance scope

- Evidence: IDL workflow reports `697 PASS / 27 UNTESTED`, `strict_ready=false`; no full WPT/idlharness runtime result is recorded for this migration checkpoint.
- Resolution: pin the relevant WPT/idlharness source and run the supported Core/V8 adapter suite. Keep `NOT_RUN`/`UNTESTED` explicit.

## Guardrail — legacy deletion

The legacy parser, generic converters, metadata adapters, and native Web API implementations remain because caller migration and ownership equivalence have not been demonstrated for the full scope. They must not be deleted in this checkpoint.
