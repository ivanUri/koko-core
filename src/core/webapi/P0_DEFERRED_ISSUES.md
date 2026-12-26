# P0 deferred issues

These items are intentionally outside the P0 structural closure. They are
tracked as explicit work, not hidden by generated declarations.

1. Functional implementation: 1,007 runtime definitions remain stub or
   partial according to `status_report.json`.
2. Signature evidence: 3,043 member matches are present by name/kind/static
   identity but lack an exact static signature proof. They are represented as
   `unverified_members` supplements and are not counted as missing structure.
3. External expressions: 441 references are classified in `types/graph.zig`.
   Legacy parser-boundary expressions remain visible for later WebIDL parser
   normalization instead of being silently converted to local definitions.
4. Runtime behavior: generated stubs provide deterministic fallback shapes,
   but they are not semantic Web API implementations.
5. Validation: build, runtime tests, WPT, benchmarks, and CI were not run as
   part of P0.
6. Boundary migration: existing browser/frame implementation dependencies need
   gradual migration behind the engine and V8 contracts; P0 records the seam
   and does not rewrite runtime ownership.
7. Upstream evidence: WebRef is pinned for this inventory, while optional
   Chromium, WPT, and browser-compat checkouts may remain unfetched.
