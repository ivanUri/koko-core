# P0 deferred issues

This file records work intentionally left for P1. P0 establishes declarations,
ownership, status tracking, and boundaries; it does not claim functional Web
API completeness.

- The pinned WebRef inventory contains 2,921 definitions and 14,942 members.
  Non-runtime definitions (dictionaries, enums, typedefs, callbacks and mixins)
  are retained in the manifest but are not installed as global constructors.
- The generated runtime projection provides WebIDL-shaped fallback behavior for
  runtime definitions that have no handwritten owner. Those fallbacks remain
  `stub` and must not be treated as browser behavior.
- Static source inventory can identify declarations and owners, but cannot
  prove semantics. No component is promoted to `verified` without explicit
  runtime evidence.
- The current runtime registry keeps its historical Page/Worker ordering and
  class IDs. Expanding exposure contexts and integrating every generated worker
  surface is a P1 migration because it can change snapshot identity.
- Type metadata preserves the canonical WebIDL type expression and argument
  JSON from the pinned inventory. A typed conversion graph and full WebIDL
  conversion execution remain P1 work in `koko-idl` integration.
- A normal Zig build was not run for this P0 pass, per the request. The last
  attempted build was blocked by the existing `depot_tools` symlink permission
  error on Windows.
