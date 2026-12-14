//! Hardened wire-level MCP helpers shared with the standalone MCP library.

pub const rpc = @import("mcp").rpc;
pub const protocol = @import("mcp").protocol;
pub const Framer = @import("mcp").Framer;

pub const max_message_bytes: usize = 16 * 1024 * 1024;

test "core MCP wire facade rejects duplicate JSON-RPC keys" {
    const duplicate = "{\"jsonrpc\":\"2.0\",\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"ping\"}";
    try std.testing.expectError(error.InvalidEnvelope, rpc.parse(std.testing.allocator, duplicate, max_message_bytes));
}

const std = @import("std");
