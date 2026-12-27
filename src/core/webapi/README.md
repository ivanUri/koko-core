# Web API architecture

Koko keeps Web API ownership in three explicit layers:

```text
src/core/webapi/                 domain implementations
  modules/                       one physical API module tree
    dom/                         DOM implementation modules
    <domain>/                    CSS, events, network, streams, etc.
    <domain>/generated/          WebRef stubs co-located with their source spec
  generated/                     context-specific generated aggregates
  types/                         typed definition skeletons and dependency graph
  catalog.zig                    ordered catalog of handwritten JsApi types
  status.zig                     shared implementation-state vocabulary
  status_report.json             generated P0 structural/functional summary
  compatibility/reports/generated-runtime-tests.json
                                latest deterministic generated-runtime test evidence
  structural_report.json         generated typed declaration coverage report
  generated_manifest.json        complete WebRef declaration inventory
  generated_types.zig            generated declaration metadata

src/core/bindings/ApiRegistry.zig
                                context registration and class-ID flattening
```

`catalog.zig` is the canonical catalog for semantic implementations. It
does not contain implementation logic; it only owns the existing registration
order for Page, DedicatedWorker and SharedWorker. This keeps class IDs and
snapshot indices stable while allowing the implementation files to remain
organized by Web API domain.

There is no `modules/base/` compatibility bucket: handwritten ownership is
domain-local and the catalog is the only registration index. Generated WebRef
stubs are co-located under `modules/<spec>/generated/`, next to the handwritten owner for that specification. The context aggregates in
`generated/` select the same stubs for Page, DedicatedWorker, SharedWorker,
ServiceWorker and Worklet; they never replace a handwritten binding.
`generated_manifest.json` and `generated_types.zig` describe all
WebRef definitions, including declarations that are not runtime constructors;
they are metadata inputs for future semantic bindings, not global APIs.
Each definition and member also carries `stub`, `partial`, `implemented`,
`verified`, or `out_of_scope` status, its owner, dependencies, and missing
implementation IDs. Structural completeness is intentionally reported
separately from functional verification.
`types/catalog.zig` is the source-level structural catalog for every WebIDL
definition kind; `types/graph.zig` records inheritance, includes and named type
dependencies without installing non-runtime definitions as globals.

The ownership contract is machine-readable in
`compatibility/inventory/webapi-architecture.json`. New handwritten APIs must
be added to a domain module and to `catalog.zig`; new WebRef surfaces must be
regenerated into `modules/<spec>/generated/` with aggregates refreshed in
`generated/`. `ApiRegistry.zig` should only compose these catalogs and
preserve their order.

Run `npm run bindings:contracts` to regenerate the deterministic contract
fixture and worklist. The fixture checks generated globals, prototype
placement, constructor arity and member callability. It reports
`unsupported` for secure-context or non-Window exposure and fails only for a
missing generated surface; it does not promote a stub to semantic support.
The latest runtime evidence is recorded in
`compatibility/reports/generated-contract-runtime.json`.

The selectedness-setting regression is covered by
`regression/select_option_selectedness.html`: `option.selected` delegates to
the owning `HTMLSelectElement`, preserving the select-one exclusivity invariant
while leaving multiple-select options independent.
