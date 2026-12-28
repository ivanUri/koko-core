# Web API architecture

Every Web API Koko exposes has a real implementation:

```text
src/core/webapi/                 domain implementations
  modules/                       one physical API module tree
    dom/                         DOM implementation modules
    <domain>/                    CSS, events, network, streams, etc.
  catalog.zig                    ordered catalog of JsApi types

src/core/bindings/ApiRegistry.zig
                                context registration and class-ID flattening
```

`catalog.zig` does not contain implementation logic; it only owns the
registration order for Page, DedicatedWorker and SharedWorker. This keeps class
IDs and snapshot indices stable while the implementation files stay organized
by Web API domain.

There are no generated placeholders: an interface without an implementation is
absent from the global object, so pages see it as unsupported through ordinary
feature detection. Add a new API as a domain module and register it in
`catalog.zig`. The ownership contract is machine-readable in
`compatibility/inventory/webapi-architecture.json`.

The selectedness-setting regression is covered by
`regression/select_option_selectedness.html`: `option.selected` delegates to
the owning `HTMLSelectElement`, preserving the select-one exclusivity invariant
while leaving multiple-select options independent.
