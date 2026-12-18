# Integrated Koko libraries

`koko-core` pins the four standalone Koko libraries in `build.zig.zon` at
audited commits. They are exposed through `koko.integrations` and through the
focused adapters below:

| Library | Core adapter | Responsibility |
| --- | --- | --- |
| `koko-idl` | `koko.webidl_native` | Native WebIDL parsing, diagnostics and compilation |
| `koko-markdown` | `koko.markdown_external` | Bounded HTML-to-Markdown conversion for HTML snapshots |
| `koko-websocket` | `koko.websocket_protocol` | RFC 6455 frames and negotiated per-message deflate |
| `koko-mcp` | `protocols/mcp/router.zig` and `koko.integrations.mcp` | Strict JSON-RPC/MCP wire validation and protocol types |

The existing DOM Markdown exporter, browser WebSocket lifecycle, and
browser-aware MCP tools remain the compatibility/application layers. The
standalone packages provide the audited leaf functionality; they do not own
core browser state, sockets, V8 isolates, or protocol sessions.

## Build and use

The package revisions are fetched by Zig from pinned immutable revisions. A
normal core build therefore resolves all four dependencies deterministically:

```zig
const koko = @import("koko");

const markdown = try koko.markdown_external.convert(allocator, html, .{
    .mode = .ai,
    .extract_main = true,
    .safe_links = true,
});
defer allocator.free(markdown);
```

The Core build also exposes a focused compiler and generated-surface gate for
the representative WebIDL fixture:

```sh
zig build webidl-check -Doptimize=Debug
zig build webidl-bindings-check -Doptimize=Debug
```

The first gate proves that the pinned `koko-idl` executable parses and
semantically validates a Core-owned IDL input. The second separately generates
the executable binding ABI, including boolean attributes, and compiles the
generated module into the Core build graph. The runtime smoke is covered by the
native suite in `src/browser/tests/regression/koko_idl_generated_binding.html`:
the generated constructor, method, boolean accessor, borrowed handle mapping,
brand rejection and Core exception path execute through V8. The same gate now
also drives the production `TextEncoder` registration pilot, covering
`USVString`, `Uint8Array`, optional-default handling and pending JS exception
identity. These are bounded pilots, not a claim that the existing Web API
inventory has migrated to generated registration.

MCP stdio and HTTP session dispatch both pass requests through the strict
`koko-mcp` JSON-RPC parser. Invalid UTF-8, duplicate top-level keys, malformed
envelopes, over-deep JSON, and oversized messages are rejected before a core
tool is invoked.

The four packages are intentionally not imported by `src/engine.zig`; the
engine-only embedder boundary stays free of CLI/protocol exports. Full runtime
consumers use `src/integrations.zig` and the focused adapters.
