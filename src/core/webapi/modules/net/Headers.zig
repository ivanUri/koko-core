const std = @import("std");

const js = @import("../../../js/js.zig");

const URLSearchParams = @import("URLSearchParams.zig");
const String = @import("../../../../support/string.zig").String;
const KeyValueList = @import("../dom/KeyValueList.zig");

const ForbiddenHeaders = @import("ForbiddenHeaders.zig");
const Execution = js.Execution;
const Allocator = std.mem.Allocator;

const Headers = @This();

_list: KeyValueList,
/// Headers of a response from the network cannot be changed by script.
_immutable: bool = false,

pub const InitOpts = union(enum) {
    obj: *Headers,
    strings: []const [2][]const u8,
    js_obj: js.Object,
};

pub fn init(opts_: ?InitOpts, exec: *const Execution) !*Headers {
    const list = if (opts_) |opts| switch (opts) {
        .obj => |obj| try KeyValueList.copy(exec.arena, obj._list),
        // Any iterable of pairs (a Map, say) is a sequence, not a record.
        .js_obj => |js_obj| if (try URLSearchParams.hasIterator(js_obj, exec))
            try normalizedPairs(try URLSearchParams.paramsFromIterator(exec.call_arena, js_obj, exec), exec)
        else
            try KeyValueList.fromJsObject(exec.arena, js_obj, normalizeHeaderName, exec.buf),
        .strings => |kvs| try KeyValueList.fromArray(exec.arena, kvs, normalizeHeaderName, exec.buf),
    } else KeyValueList.init();

    for (list._entries.items) |*entry| {
        const value = try normalizeHeaderValue(entry.value.str());
        if (value.len != entry.value.str().len) entry.value = try String.init(exec.arena, value, .{});
    }

    return exec._factory.create(Headers{
        ._list = list,
    });
}

fn normalizedPairs(pairs: KeyValueList, exec: *const Execution) !KeyValueList {
    var list = KeyValueList.init();
    for (pairs._entries.items) |entry| {
        if (!isValidHeaderName(entry.name.str())) return error.TypeError;
        try list.append(exec.arena, normalizeHeaderName(entry.name.str(), exec.buf), entry.value.str());
    }
    return list;
}

/// Surrounding whitespace is not part of a value; line breaks and NUL are invalid.
fn normalizeHeaderValue(value: []const u8) error{TypeError}![]const u8 {
    const trimmed = std.mem.trim(u8, value, " \t\r\n");
    if (std.mem.findAny(u8, trimmed, "\x00\r\n") != null) return error.TypeError;
    return trimmed;
}

pub fn append(self: *Headers, name: []const u8, raw_value: []const u8, exec: *const Execution) !void {
    if (self._immutable or !isValidHeaderName(name)) return error.TypeError;
    const value = try normalizeHeaderValue(raw_value);
    if (ForbiddenHeaders.shouldOmitRequestHeader(name, value, exec.buf, exec.call_arena)) return;
    const normalized_name = normalizeHeaderName(name, exec.buf);
    try self._list.append(exec.arena, normalized_name, value);
}

/// Append a response header (Fetch forbidden-header rules apply to requests only).
pub fn appendResponse(self: *Headers, name: []const u8, value: []const u8, exec: *const Execution) !void {
    // Wire headers may be non-HTTP-token; still store them for get/iteration.
    const normalized_name = normalizeHeaderName(name, exec.buf);
    try self._list.append(exec.arena, normalized_name, value);
}

pub fn delete(self: *Headers, name: []const u8, exec: *const Execution) !void {
    if (self._immutable or !isValidHeaderName(name)) return error.TypeError;
    const normalized_name = normalizeHeaderName(name, exec.buf);
    self._list.delete(normalized_name, null);
}

pub fn get(self: *const Headers, name: []const u8, exec: *const Execution) !?[]const u8 {
    if (!isValidHeaderName(name)) return error.TypeError;
    const normalized_name = normalizeHeaderName(name, exec.buf);
    const all_values = try self._list.getAll(exec.call_arena, normalized_name);

    if (all_values.len == 0) {
        return null;
    }
    if (all_values.len == 1) {
        return all_values[0];
    }
    return try std.mem.join(exec.call_arena, ", ", all_values);
}

pub fn has(self: *const Headers, name: []const u8, exec: *const Execution) !bool {
    if (!isValidHeaderName(name)) return error.TypeError;
    const normalized_name = normalizeHeaderName(name, exec.buf);
    return self._list.has(normalized_name);
}

pub fn set(self: *Headers, name: []const u8, raw_value: []const u8, exec: *const Execution) !void {
    if (self._immutable or !isValidHeaderName(name)) return error.TypeError;
    const value = try normalizeHeaderValue(raw_value);
    if (ForbiddenHeaders.shouldOmitRequestHeader(name, value, exec.buf, exec.call_arena)) return;
    const normalized_name = normalizeHeaderName(name, exec.buf);
    try self._list.set(exec.arena, normalized_name, value);
}

pub fn keys(self: *Headers, exec: *const js.Execution) !*KeyValueList.CombinedKeyIterator {
    return KeyValueList.CombinedKeyIterator.init(.{ .list = self, .kv = &self._list }, exec);
}

pub fn values(self: *Headers, exec: *const js.Execution) !*KeyValueList.CombinedValueIterator {
    return KeyValueList.CombinedValueIterator.init(.{ .list = self, .kv = &self._list }, exec);
}

pub fn entries(self: *Headers, exec: *const js.Execution) !*KeyValueList.CombinedEntryIterator {
    return KeyValueList.CombinedEntryIterator.init(.{ .list = self, .kv = &self._list }, exec);
}

/// Return each response `Set-Cookie` field-value without combining it with the
/// other fields.  `Headers.get()` uses the normal comma-joined representation,
/// but Set-Cookie is intentionally not a comma-list: cookie attributes may
/// contain commas (for example in Expires).  Keep this extraction on the
/// canonical header list so both constructed and network responses have the
/// same semantics.
pub fn getSetCookie(self: *Headers, exec: *const Execution) !js.Array {
    const local = exec.context.local orelse return error.InvalidState;
    var count: u32 = 0;
    for (self._list._entries.items) |entry| {
        if (std.ascii.eqlIgnoreCase(entry.name.str(), "set-cookie")) count += 1;
    }

    const result = local.newArray(count);
    var index: u32 = 0;
    for (self._list._entries.items) |entry| {
        if (!std.ascii.eqlIgnoreCase(entry.name.str(), "set-cookie")) continue;
        if (!try result.set(index, entry.value.str(), .{})) return error.FailedToCreateArray;
        index += 1;
    }
    return result;
}

pub fn forEach(self: *Headers, cb_: js.Function, js_this_: ?js.Object, exec: *const Execution) !void {
    const cb = if (js_this_) |js_this| try cb_.withThis(js_this) else cb_;

    // Spec: forEach sees combined values (same as iterator).
    var it: KeyValueList.Iterator = .{ .index = 0, .kv = &self._list, .list = self };
    while (it.nextCombined(exec)) |entry| {
        // Web IDL callback exceptions are observable by the caller.  Re-throw
        // the original JS value instead of converting it to a log-only native
        // error and continuing with the remaining headers.
        try cb.callRethrow(void, .{ entry[1], entry[0], self });
    }
}

// TODO: do we really need 2 different header structs??
const http = @import("../../../../runtime/network/http.zig");
pub fn populateHttpHeader(self: *Headers, allocator: Allocator, http_headers: *http.Headers, buf: []u8) !void {
    // An author header replaces the client's default of the same name instead
    // of being sent beside it. All are removed before any is added, as the
    // author list may repeat a name.
    for (self._list._entries.items) |entry| {
        const name = entry.name.str();
        if (ForbiddenHeaders.shouldOmitRequestHeader(name, entry.value.str(), buf, allocator)) continue;
        try http_headers.remove(name);
    }
    for (self._list._entries.items) |entry| {
        const name = entry.name.str();
        const value = entry.value.str();
        if (ForbiddenHeaders.shouldOmitRequestHeader(name, value, buf, allocator)) continue;
        const merged = try std.mem.concatWithSentinel(allocator, u8, &.{ name, ": ", value }, 0);
        try http_headers.add(merged);
    }
}

fn normalizeHeaderName(name: []const u8, buf: []u8) []const u8 {
    if (name.len > buf.len) {
        return name;
    }
    return std.ascii.lowerString(buf, name);
}

/// Fetch "valid header name" = HTTP token (RFC 9110 tchar). Non-ASCII (e.g. Ā)
/// must throw TypeError on Headers API entry points.
fn isValidHeaderName(name: []const u8) bool {
    if (name.len == 0) return false;
    for (name) |c| {
        // tchar: !#$%&'*+-.^_`|~ DIGIT ALPHA
        switch (c) {
            '0'...'9', 'a'...'z', 'A'...'Z' => {},
            '!', '#', '$', '%', '&', '\'', '*', '+', '-', '.', '^', '_', '`', '|', '~' => {},
            else => return false,
        }
    }
    return true;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Headers);

    pub const Meta = struct {
        pub const name = "Headers";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(Headers.init, .{});
    pub const append = bridge.function(Headers.append, .{});
    pub const delete = bridge.function(Headers.delete, .{});
    pub const get = bridge.function(Headers.get, .{});
    pub const getSetCookie = bridge.function(Headers.getSetCookie, .{});
    pub const has = bridge.function(Headers.has, .{});
    pub const set = bridge.function(Headers.set, .{});
    pub const keys = bridge.function(Headers.keys, .{});
    pub const values = bridge.function(Headers.values, .{});
    pub const entries = bridge.function(Headers.entries, .{});
    // Fetch Headers is iterable (default iterator === entries). Without this,
    // `for (const [k,v] of headers)` / `[...headers]` throw "headers is not iterable"
    // and break real sites that iterate Response.headers.
    pub const symbol_iterator = bridge.iterator(Headers.entries, .{});
    pub const forEach = bridge.function(Headers.forEach, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: Headers" {
    try testing.htmlRunner("net/headers.html", .{});
}

test "WebApi: Headers.getSetCookie preserves response field values" {
    try testing.htmlRunner("regression/headers_get_set_cookie.html", .{});
}

test "WebApi: Headers.forEach propagates callback exceptions" {
    try testing.htmlRunner("regression/headers_foreach_exception.html", .{});
}
