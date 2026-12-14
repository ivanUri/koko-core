//! Public integration surface for the standalone Koko libraries.
//!
//! The core keeps browser lifecycle and protocol adapters here, while the
//! standalone packages remain independently testable and reusable.  Exporting
//! them from one namespace gives embedders a stable way to opt into the native
//! IDL compiler, HTML-to-Markdown renderer, WebSocket codec, and MCP protocol
//! types without reaching into build-module names.

pub const idl = @import("koko_idl");
pub const markdown = @import("koko_markdown");
pub const websocket = @import("websocket");
pub const mcp = @import("mcp");

test {
    _ = idl.compiler;
    _ = markdown.convert;
    _ = websocket.frame;
    _ = mcp.rpc;
}
