// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as published by
// the Free Software Foundation, either version 3 of the License, or (at your
// option) any later version.

const std = @import("std");
const CDP = @import("../CDP.zig");

pub fn processMessage(cmd: *CDP.Command) !void {
    const action = std.meta.stringToEnum(enum { resolveBlob, read, close }, cmd.input.action) orelse return error.UnknownMethod;
    switch (action) {
        .read => return read(cmd),
        .close => return close(cmd),
        .resolveBlob => {
            const params = (try cmd.params(struct {
                objectId: []const u8,
            })) orelse return error.InvalidParams;

            // Blob object ids are owned by the inspector's remote-object
            // table. The current public Zig boundary only exposes node
            // unwrapping; returning a made-up UUID would be observably wrong
            // and could leak a handle past navigation. Keep this explicit
            // until the inspector exposes a typed Blob resolver.
            _ = params;
            return cmd.sendError(-32000, "IO.resolveBlob requires typed inspector Blob resolution", .{});
        },
    }
}

const max_chunk = 1024 * 1024;

fn read(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        handle: []const u8,
        offset: ?usize = null,
        size: ?usize = null,
    })) orelse return error.InvalidParams;

    const bc = cmd.browser_context orelse return error.BrowserContextNotLoaded;
    const stream = findStream(bc, params.handle) orelse return cmd.sendError(-32602, "Invalid stream handle", .{});

    const start = @min(params.offset orelse stream.offset, stream.data.len);
    const chunk = stream.data[start..][0..@min(params.size orelse max_chunk, max_chunk, stream.data.len - start)];
    stream.offset = start + chunk.len;

    const encoder = std.base64.standard.Encoder;
    return cmd.sendResult(.{
        .base64Encoded = true,
        .data = encoder.encode(try cmd.arena.alloc(u8, encoder.calcSize(chunk.len)), chunk),
        .eof = stream.offset == stream.data.len,
    }, .{});
}

fn close(cmd: *CDP.Command) !void {
    const params = (try cmd.params(struct {
        handle: []const u8,
    })) orelse return error.InvalidParams;

    const bc = cmd.browser_context orelse return error.BrowserContextNotLoaded;
    const id = std.fmt.parseInt(u32, params.handle, 10) catch 0;
    if (!bc.streams.remove(id)) {
        return cmd.sendError(-32602, "Invalid stream handle", .{});
    }
    return cmd.sendResult(null, .{});
}

fn findStream(bc: *CDP.BrowserContext, handle: []const u8) ?*CDP.BrowserContext.Stream {
    const id = std.fmt.parseInt(u32, handle, 10) catch return null;
    return bc.streams.getPtr(id);
}

const testing = @import("../testing.zig");
test "cdp.IO: a printed PDF is read back as a stream" {
    const LogFilter = @import("../../../testing/testing.zig").LogFilter;
    const filter: LogFilter = .init(&.{.not_implemented});
    defer filter.deinit();

    var ctx = try testing.context();
    defer ctx.deinit();
    _ = try ctx.loadBrowserContext(.{ .id = "BID-9", .url = "hi.html", .target_id = "FID-000000000X".* });

    try ctx.processMessage(.{ .id = 1, .method = "Page.printToPDF", .params = .{ .transferMode = "ReturnAsStream" } });
    try ctx.expectSentResult(.{ .data = "", .stream = "1" }, .{ .id = 1 });

    const pdf = @embedFile("screenshot.pdf");
    const encoder = std.base64.standard.Encoder;
    var head: [encoder.calcSize(5)]u8 = undefined;
    try ctx.processMessage(.{ .id = 2, .method = "IO.read", .params = .{ .handle = "1", .size = 5 } });
    try ctx.expectSentResult(.{
        .base64Encoded = true,
        .data = encoder.encode(&head, pdf[0..5]),
        .eof = false,
    }, .{ .id = 2 });

    var rest: [encoder.calcSize(pdf.len - 5)]u8 = undefined;
    try ctx.processMessage(.{ .id = 3, .method = "IO.read", .params = .{ .handle = "1" } });
    try ctx.expectSentResult(.{
        .base64Encoded = true,
        .data = encoder.encode(&rest, pdf[5..]),
        .eof = true,
    }, .{ .id = 3 });

    try ctx.processMessage(.{ .id = 4, .method = "IO.close", .params = .{ .handle = "1" } });
    try ctx.expectSentResult(null, .{ .id = 4 });
    try ctx.processMessage(.{ .id = 5, .method = "IO.read", .params = .{ .handle = "1" } });
    try ctx.expectSentError(-32602, "Invalid stream handle", .{ .id = 5 });
}
