# KOKO-CORE P0 structural closure

Status: **closed for structural completeness**.

This closure is based on the pinned WebRef inventory at
`compatibility/reports/webref-window/webidl.json` and its content hash
`sha256:f52a1aacf8e35db6b4f8de57a1398cf7613527a6c1846dc9628213d64b09b172`.
The upstream WebRef policy record is kept in
`compatibility/upstream/manifest.json`.

## Structural result

- 2,921 typed definition declarations across 335 specification groups.
- 14,942 typed members across all WebIDL definition kinds.
- 0 unknown type representations and 0 unknown member kinds.
- 0 missing structural declarations and 0 orphan declarations.
- 441 external references are classified in `types/graph.zig`; unresolved
  references are reported separately.
- `TypeDescriptor` uses stable IDs and pointer-based typedef targets; it no
  longer contains a recursive value field.
- Every definition exposes a typed `NativeSkeleton` contract. Runtime stubs,
  structural declarations, and registration aggregates remain separate layers.
- Supplements contain typed `missing_members` and `unverified_members`; they
  never emit `.unknown` or claim runtime ownership.

## Ownership and boundary result

- `modules/base/` is not part of the architecture. Handwritten APIs remain in
  domain folders and `catalog.zig` remains the registration authority.
- Generated runtime files are under `modules/<spec>/generated/`; generated
  structural files are under `types/<spec>/<kind>/`.
- Context aggregates are generated for Page, DedicatedWorker, SharedWorker,
  ServiceWorker, and Worklet. Exposure metadata remains the selection source.
- `src/engine/contracts.zig` defines the host-independent Web Engine seam,
  lifecycle, ownership, scheduler, resource, security, layout, rendering, and
  platform contracts. `src/engine/v8_adapter_contracts.zig` is the opaque V8
  adapter seam.

## Explicit non-claims

P0 closes structure and ownership only. It does not claim that all APIs are
functionally implemented or behaviorally verified. The current structural
report records 1,007 implementation gaps and 3,043 signature matches that
remain unverified by a complete static signature. No build, runtime test, WPT,
benchmark, or CI run was performed for this closure.

See [`P0_DEFERRED_ISSUES.md`](P0_DEFERRED_ISSUES.md) for the bounded residual
issues and [`P1_BACKLOG.md`](P1_BACKLOG.md) for the next implementation phase.
