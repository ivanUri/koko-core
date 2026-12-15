//! Core-facing facade for the standalone RFC 6455 codec.
//!
//! Network ownership, proxying and browser lifecycle stay in WebSocketClient;
//! this module exposes the audited wire codec and per-message deflate helpers
//! to transports that need a bounded, allocation-free protocol layer.

const websocket = @import("websocket");

pub const Frame = websocket.Frame;
pub const Peer = websocket.Peer;
pub const Opcode = websocket.Opcode;
pub const ParseError = websocket.frame.ParseError;
pub const EncodeError = websocket.frame.EncodeError;

pub const parse = websocket.frame.parse;
pub const parseWithRsv1 = websocket.frame.parseWithRsv1;
pub const parseHeader = websocket.frame.parseHeader;
pub const parseHeaderWithRsv1 = websocket.frame.parseHeaderWithRsv1;
pub const encodedSize = websocket.frame.encodedSize;
pub const encode = websocket.frame.encode;
pub const encodeHeader = websocket.frame.encodeHeader;
pub const encodeHeaderWithRsv1 = websocket.frame.encodeHeaderWithRsv1;
pub const mask = websocket.frame.mask;
pub const compression = websocket.compression;

test "core WebSocket protocol facade parses a server text frame" {
    const bytes = [_]u8{ 0x81, 0x02, 'o', 'k' };
    const parsed = (try parse(&bytes, .server, 1024)).?;
    try std.testing.expectEqual(Opcode.text, parsed.opcode);
    try std.testing.expectEqualStrings("ok", parsed.payload);
}

const std = @import("std");
