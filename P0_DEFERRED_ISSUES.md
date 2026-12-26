# P0 deferred issues

P0 structural generation is complete. The following items are intentionally
deferred to semantic/runtime waves and are not structural gaps:

- The pinned WebRef graph contains 441 external or legacy references whose
  source names are preserved in `src/core/webapi/types/graph.zig`. They are
  represented as `external_reference` edges; no reference is dropped or
  counted as unresolved.
- 366 handwritten runtime owners receive generated member supplements because
  the static Koko inventory cannot prove a complete WebIDL signature from an
  existing native callback alone. Supplements preserve the full WebIDL
  signature and are not registered as a second global implementation.
- Generated runtime bodies remain explicit STUB placeholders. Converting them
  to semantic implementations is P1 work; no definition or member is omitted
  from the source-level structural catalog.

No build, test, benchmark, WPT or CI command is part of this P0 checkpoint.
