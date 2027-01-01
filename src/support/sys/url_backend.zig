//! Standard UTF-8 URL parsing backed by the locked Rust url crate.
//! This is separate from navigation's legacy-encoding resolution until that
//! call graph has passed its own migration gates. No silent fallback.
const std = @import("std");
const Handle = opaque {};

extern fn koko_url_parse(
    text: [*]const u8,
    len: usize,
    base: [*]const u8,
    base_len: usize,
    has_base: u8,
    out: *?*Handle,
) i32;
extern fn koko_url_serialized(handle: *const Handle, len: *usize) ?[*]const u8;
extern fn koko_url_free(handle: *Handle) void;

pub const Error = error{ TypeError, InvalidUtf8, UrlBackendFailure };

fn open(text: []const u8, base: ?[]const u8) Error!*Handle {
    var out: ?*Handle = null;
    const base_bytes = base orelse "";
    const status = koko_url_parse(text.ptr, text.len, base_bytes.ptr, base_bytes.len, @intFromBool(base != null), &out);
    return switch (status) {
        0 => out orelse error.UrlBackendFailure,
        1 => error.TypeError,
        2 => error.InvalidUtf8,
        else => error.UrlBackendFailure,
    };
}

fn dupeSentinel(allocator: std.mem.Allocator, bytes: []const u8) ![:0]u8 {
    const result = try allocator.allocSentinel(u8, bytes.len, 0);
    @memcpy(result, bytes);
    return result;
}

pub fn parse(allocator: std.mem.Allocator, text: []const u8, base: ?[]const u8) (Error || std.mem.Allocator.Error)![:0]const u8 {
    const handle = try open(text, base);
    defer koko_url_free(handle);
    var len: usize = 0;
    const ptr = koko_url_serialized(handle, &len) orelse return error.UrlBackendFailure;
    return dupeSentinel(allocator, ptr[0..len]);
}

pub fn canParse(text: []const u8, base: ?[]const u8) Error!bool {
    const handle = open(text, base) catch |err| switch (err) {
        error.TypeError => return false,
        else => return err,
    };
    koko_url_free(handle);
    return true;
}

test "Rust URL backend copies canonical href into the caller allocator" {
    const allocator = std.testing.allocator;
    const href = try parse(allocator, "../b", "https://example.com/a/c");
    defer allocator.free(href);
    try std.testing.expectEqualStrings("https://example.com/b", href);
    try std.testing.expectEqual(@as(u8, 0), href[href.len]);
    try std.testing.expect(!(try canParse("https://example.com", "")));
    try std.testing.expect(try canParse("https://example.com", null));
    try std.testing.expectError(error.TypeError, parse(allocator, "bad", null));
}

pub const Component = enum(u8) { protocol, host, hostname, port, pathname, search, hash, username, password };
extern fn koko_url_set(current: [*]const u8, current_len: usize, component: u8, value: [*]const u8, value_len: usize, out: *?*Handle) i32;

pub fn set(allocator: std.mem.Allocator, current: []const u8, component: Component, value: []const u8) (Error || std.mem.Allocator.Error)![:0]const u8 {
    var out: ?*Handle = null;
    const status = koko_url_set(current.ptr, current.len, @backingInt(component), value.ptr, value.len, &out);
    const handle = switch (status) {
        0 => out orelse return error.UrlBackendFailure,
        1 => return error.TypeError,
        2 => return error.InvalidUtf8,
        else => return error.UrlBackendFailure,
    };
    defer koko_url_free(handle);
    var len: usize = 0;
    const ptr = koko_url_serialized(handle, &len) orelse return error.UrlBackendFailure;
    return dupeSentinel(allocator, ptr[0..len]);
}

extern fn koko_url_parse_encoded(text: [*]const u8, len: usize, base: [*]const u8, base_len: usize, has_base: u8, label: [*]const u8, label_len: usize, out: *?*Handle) i32;

pub fn parseEncoded(allocator: std.mem.Allocator, text: []const u8, base: ?[]const u8, label: []const u8) (Error || std.mem.Allocator.Error)![:0]const u8 {
    var out: ?*Handle = null;
    const b = base orelse "";
    const status = koko_url_parse_encoded(text.ptr, text.len, b.ptr, b.len, @intFromBool(base != null), label.ptr, label.len, &out);
    const handle = switch (status) {
        0 => out orelse return error.UrlBackendFailure,
        1 => return error.TypeError,
        2 => return error.InvalidUtf8,
        else => return error.UrlBackendFailure,
    };
    defer koko_url_free(handle);
    var len: usize = 0;
    const ptr = koko_url_serialized(handle, &len) orelse return error.UrlBackendFailure;
    return dupeSentinel(allocator, ptr[0..len]);
}

pub const ComponentKind = enum(u8) {
    protocol,
    username,
    password,
    host,
    hostname,
    port,
    pathname,
    search,
    hash,
};
extern fn koko_url_component_range(text: [*]const u8, len: usize, kind: u8, start: *usize, end: *usize) i32;

/// Returns a zero-copy component for an already canonical URL. Noncanonical
/// inputs intentionally fall back to the legacy borrowed-slice helpers.
pub fn componentRange(text: []const u8, kind: ComponentKind) ?[]const u8 {
    var start: usize = 0;
    var end: usize = 0;
    if (koko_url_component_range(text.ptr, text.len, @backingInt(kind), &start, &end) != 0) return null;
    if (start > end or end > text.len) return null;
    return text[start..end];
}

const BytesSink = *const fn (*anyopaque, [*]const u8, usize) callconv(.c) u8;
extern fn koko_url_text(kind: u8, ptr: [*]const u8, len: usize, ctx: *anyopaque, sink: BytesSink) i32;
pub const TextKind = enum(u8) { origin, host, form_value };
const TextContext = struct {
    allocator: std.mem.Allocator,
    result: ?[]u8 = null,
    failed: bool = false,
    fn receive(raw: *anyopaque, ptr: [*]const u8, len: usize) callconv(.c) u8 {
        const self: *TextContext = @ptrCast(@alignCast(raw));
        const copy = self.allocator.dupe(u8, ptr[0..len]) catch {
            if (self.result) |previous| self.allocator.free(previous);
            self.result = null;
            self.failed = true;
            return 0;
        };
        if (self.result) |previous| self.allocator.free(previous);
        self.result = copy;
        return 1;
    }
};
pub fn textResult(allocator: std.mem.Allocator, kind: TextKind, text: []const u8) !?[]u8 {
    var ctx = TextContext{ .allocator = allocator };
    const status = koko_url_text(@backingInt(kind), text.ptr, text.len, &ctx, TextContext.receive);
    if (ctx.failed) return error.OutOfMemory;
    return switch (status) {
        0 => ctx.result orelse error.UrlBackendFailure,
        1 => null,
        else => error.UrlBackendFailure,
    };
}
pub const PairSink = *const fn (*anyopaque, [*]const u8, usize, [*]const u8, usize) callconv(.c) u8;
extern fn koko_form_parse(ptr: [*]const u8, len: usize, ctx: *anyopaque, sink: PairSink) i32;
pub fn parseForm(text: []const u8, ctx: *anyopaque, sink: PairSink) !void {
    if (koko_form_parse(text.ptr, text.len, ctx, sink) != 0) return error.UrlBackendFailure;
}
