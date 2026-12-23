// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as
// published by the Free Software Foundation, either version 3 of the
// License, or (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with this program.  If not, see <https://www.gnu.org/licenses/>.

const std = @import("std");
const idl = @import("koko_idl");
const js = @import("../js/js.zig");
const Caller = js.Caller;
const TaggedOpaque = @import("../js/TaggedOpaque.zig");
const WebIDLAdapter = @import("../js/WebIDLAdapter.zig");
const generated = @import("../js/webidl_native.zig").generated.URL;

const U = @import("../browser/URL.zig");
const Backend = @import("../browser/URLBackend.zig");
const URLSearchParams = @import("net/URLSearchParams.zig");
const Blob = @import("Blob.zig");
const Execution = js.Execution;
const log = @import("../../support/log.zig");

const Allocator = std.mem.Allocator;

const URL = @This();

_raw: [:0]const u8,
_arena: ?Allocator = null,
_search_params: ?*URLSearchParams = null,

// convenience
pub const resolve = @import("../browser/URL.zig").resolve;
pub const eqlDocument = @import("../browser/URL.zig").eqlDocument;

pub fn init(url: [:0]const u8, base: ?[:0]const u8, exec: *const Execution) !*URL {
    return initParsed(url, if (base) |b| b else null, exec);
}

fn initParsed(url: []const u8, base: ?[]const u8, exec: *const Execution) !*URL {
    const raw = try Backend.parse(exec.arena, url, base);
    return exec._factory.create(URL{ ._raw = raw, ._arena = exec.arena });
}

// Optional non-nullable USVString: undefined/omitted means absent;
// explicit null must be converted to the string "null".
fn optionalBase(value: ?js.Value) !?[]const u8 {
    const v = value orelse return null;
    if (v.isUndefined()) return null;
    return try js.WebIDLString.usvString(v);
}

fn initWebIDL(url: js.USVString, base: ?js.Value, exec: *const Execution) !*URL {
    return initParsed(url.value, try optionalBase(base), exec);
}

pub fn getUsername(self: *const URL) []const u8 {
    return U.getUsername(self._raw);
}

pub fn setUsername(self: *URL, value: []const u8) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setUsername(self._raw, value, allocator);
}

pub fn getPassword(self: *const URL) []const u8 {
    return U.getPassword(self._raw);
}

pub fn setPassword(self: *URL, value: []const u8) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setPassword(self._raw, value, allocator);
}

pub fn getPathname(self: *const URL, exec: *const Execution) ![]const u8 {
    if (self._search_params) |sp| {
        if (sp.isMutated()) {
            const href = try self.toString(exec);
            return U.getPathname(href);
        }
    }
    return U.getPathname(self._raw);
}

pub fn getProtocol(self: *const URL) []const u8 {
    return U.getProtocol(self._raw);
}

pub fn getHostname(self: *const URL) []const u8 {
    return U.getHostname(self._raw);
}

pub fn getHost(self: *const URL) []const u8 {
    return U.getHost(self._raw);
}

pub fn getPort(self: *const URL) []const u8 {
    return U.getPort(self._raw);
}

pub fn getOrigin(self: *const URL, exec: *const Execution) ![]const u8 {
    return (try U.getOrigin(exec.call_arena, self._raw)) orelse {
        // yes, a null string, that's what the spec wants
        return "null";
    };
}

pub fn getSearch(self: *const URL, exec: *const Execution) ![]const u8 {
    // Until searchParams are mutated, preserve the original query serialization.
    if (self._search_params) |sp| {
        if (!sp.isMutated()) {
            return U.getSearch(self._raw);
        }
        if (sp.getSize() == 0) {
            return "";
        }
        var buf = std.Io.Writer.Allocating.init(exec.call_arena);
        try buf.writer.writeByte('?');
        try sp.toString(&buf.writer);
        return buf.written();
    }
    return U.getSearch(self._raw);
}

pub fn getHash(self: *const URL) []const u8 {
    return U.getHash(self._raw);
}

pub fn getSearchParams(self: *URL, exec: *const Execution) !*URLSearchParams {
    if (self._search_params) |sp| {
        return sp;
    }

    // Get current search string (without the '?')
    const search = try self.getSearch(exec);
    const search_value = if (search.len > 0) search[1..] else "";

    const params = try URLSearchParams.initFromQueryString(search_value, exec);
    self._search_params = params;
    return params;
}

pub fn setHref(self: *URL, value: []const u8, exec: *const Execution) !void {
    // URL.href setter parses with no base (relative values must throw).
    const raw = try Backend.parse(self._arena orelse exec.arena, value, null);
    self._raw = raw;

    // Update existing searchParams if it exists
    if (self._search_params) |sp| {
        const search = U.getSearch(raw);
        const search_value = if (search.len > 0) search[1..] else "";
        try sp.updateFromString(search_value, exec);
    }
}

fn setHrefWebIDL(self: *URL, value: js.USVString, exec: *const Execution) !void {
    return self.setHref(value.value, exec);
}

pub fn setProtocol(self: *URL, value: []const u8) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setProtocol(self._raw, value, allocator);
}

pub fn setHost(self: *URL, value: []const u8) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setHost(self._raw, value, allocator);
}

pub fn setHostname(self: *URL, value: []const u8) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setHostname(self._raw, value, allocator);
}

pub fn setPort(self: *URL, value: ?[]const u8) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setPort(self._raw, value, allocator);
}

pub fn setPathname(self: *URL, value: []const u8) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setPathname(self._raw, value, allocator);
}

pub fn setSearch(self: *URL, value: []const u8, exec: *const Execution) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setSearch(self._raw, value, allocator);

    // Update existing searchParams if it exists
    if (self._search_params) |sp| {
        const search = U.getSearch(self._raw);
        const search_value = if (search.len > 0) search[1..] else "";
        try sp.updateFromString(search_value, exec);
    }
}

pub fn setHash(self: *URL, value: []const u8) !void {
    const allocator = self._arena orelse return error.NoAllocator;
    self._raw = try U.setHash(self._raw, value, allocator);
}

fn setProtocolWebIDL(self: *URL, value: js.USVString) !void {
    return self.setProtocol(value.value);
}

fn setHostWebIDL(self: *URL, value: js.USVString) !void {
    return self.setHost(value.value);
}

fn setHostnameWebIDL(self: *URL, value: js.USVString) !void {
    return self.setHostname(value.value);
}

fn setPortWebIDL(self: *URL, value: js.USVString) !void {
    return self.setPort(value.value);
}

fn setPathnameWebIDL(self: *URL, value: js.USVString) !void {
    return self.setPathname(value.value);
}

fn setSearchWebIDL(self: *URL, value: js.USVString, exec: *const Execution) !void {
    return self.setSearch(value.value, exec);
}

fn setHashWebIDL(self: *URL, value: js.USVString) !void {
    return self.setHash(value.value);
}

fn setUsernameWebIDL(self: *URL, value: js.USVString) !void {
    return self.setUsername(value.value);
}

fn setPasswordWebIDL(self: *URL, value: js.USVString) !void {
    return self.setPassword(value.value);
}

pub fn toString(self: *const URL, exec: *const Execution) ![:0]const u8 {
    const sp = self._search_params orelse {
        return self._raw;
    };

    // Until searchParams are mutated, preserve the original href serialization.
    if (!sp.isMutated()) {
        return self._raw;
    }

    // Rebuild URL from searchParams
    const raw = self._raw;

    // Find the base (everything before ? or #)
    const base_end = std.mem.indexOfAnyPos(u8, raw, 0, "?#") orelse raw.len;
    const base = raw[0..base_end];

    // Get the hash if it exists
    const hash = self.getHash();

    // Build the new URL string
    var buf = std.Io.Writer.Allocating.init(exec.call_arena);
    if (U.isCannotBeABase(raw)) {
        const protocol = U.getProtocol(raw);
        const pathname = U.getPathname(raw);
        const serialized_path = try U.serializeCannotBeABasePath(exec.call_arena, pathname);
        try buf.writer.writeAll(protocol);
        try buf.writer.writeAll(serialized_path);
    } else {
        try buf.writer.writeAll(base);

        // Add / if missing (e.g., "https://example.com" -> "https://example.com/")
        // Only add if pathname is just "/" and not already in the base
        const pathname = U.getPathname(raw);
        if (std.mem.eql(u8, pathname, "/") and !std.mem.endsWith(u8, base, "/")) {
            try buf.writer.writeByte('/');
        }
    }

    // Only add ? if there are params
    if (sp.getSize() > 0) {
        try buf.writer.writeByte('?');
        try sp.toString(&buf.writer);
    }

    try buf.writer.writeAll(hash);
    try buf.writer.writeByte(0);

    return buf.written()[0 .. buf.written().len - 1 :0];
}

pub fn canParse(url: ?[]const u8, base: ?[]const u8) !bool {
    return Backend.canParse(url orelse "undefined", base);
}

fn canParseWebIDL(url: js.USVString, base: ?js.Value) !bool {
    return Backend.canParse(url.value, try optionalBase(base));
}

pub fn parse(url: ?[]const u8, base: ?[]const u8, exec: *const Execution) !?*URL {
    return initParsed(url orelse "undefined", base, exec) catch |err| switch (err) {
        error.TypeError => null,
        else => return err,
    };
}

fn parseWebIDL(url: js.USVString, base: ?js.Value, exec: *const Execution) !?*URL {
    return parse(url.value, try optionalBase(base), exec);
}

pub fn createObjectURL(blob: *Blob, exec: *const Execution) ![]const u8 {
    var uuid_buf: [36]u8 = undefined;
    @import("../../support/id.zig").uuidv4(&uuid_buf);

    switch (exec.context.global) {
        inline else => |g| {
            const blob_url = try std.fmt.allocPrint(
                g.arena,
                "blob:{s}/{s}",
                .{ g.origin orelse "null", uuid_buf },
            );
            try g._blob_urls.put(g.arena, blob_url, blob);
            blob.acquireRef();
            log.info(.browser, "blob URL created", .{
                .url = blob_url,
                .origin = g.origin orelse "null",
                .len = blob.getSize(),
                .mime = blob.getType(),
            });
            return blob_url;
        },
    }
}

pub fn revokeObjectURL(url: []const u8, exec: *const Execution) void {
    // Per spec: silently ignore non-blob URLs
    if (!std.mem.startsWith(u8, url, "blob:")) {
        return;
    }

    switch (exec.context.global) {
        inline else => |g| {
            if (g._blob_urls.fetchRemove(url)) |entry| {
                log.info(.browser, "blob URL revoked", .{ .url = url });
                entry.value.releaseRef(g._page);
            } else {
                log.info(.browser, "blob URL revoke ignored", .{ .url = url });
            }
        },
    }
}

const ConstructorState = struct { adapter: *WebIDLAdapter, this_handle: *const js.v8.Object };
const InstanceState = struct { adapter: *WebIDLAdapter, instance: *URL };

fn bindingArguments(local: *const js.Local, info: Caller.FunctionCallbackInfo) ![]idl.binding.Value {
    const arguments = try local.call_arena.alloc(idl.binding.Value, info.length());
    for (arguments, 0..) |*argument, index| argument.* = WebIDLAdapter.toBindingValue(&.{ .local = local }, info.getArg(@intCast(index), local));
    return arguments;
}

fn receiverValue(local: *const js.Local, info: Caller.FunctionCallbackInfo) idl.binding.Value {
    return WebIDLAdapter.toBindingValue(&.{ .local = local }, .{ .local = local, .handle = @ptrCast(info.getThis()) });
}

fn bindingFailure(local: *const js.Local, info: Caller.FunctionCallbackInfo, err: anyerror) void {
    Caller.handleWebIDLBindingError(local, err, info);
}

fn utf16ToUtf8(local: *const js.Local, units: []const u16) idl.binding.Error![]const u8 {
    return idl.strings.utf16ToUtf8(local.call_arena, units, .utf8) catch |err| WebIDLAdapter.conversionFailure(err);
}

fn utf8ToUtf16(local: *const js.Local, bytes: []const u8) idl.binding.Error![]u16 {
    var count: usize = 0;
    var index: usize = 0;
    while (index < bytes.len) {
        const length = std.unicode.utf8ByteSequenceLength(bytes[index]) catch return error.TypeError;
        if (index + length > bytes.len) return error.TypeError;
        const codepoint = std.unicode.utf8Decode(bytes[index .. index + length]) catch return error.TypeError;
        count += if (codepoint > 0xffff) 2 else 1;
        index += length;
    }
    const units = local.call_arena.alloc(u16, count) catch return error.OutOfMemory;
    var out: usize = 0;
    index = 0;
    while (index < bytes.len) {
        const length = std.unicode.utf8ByteSequenceLength(bytes[index]) catch return error.TypeError;
        const codepoint = std.unicode.utf8Decode(bytes[index .. index + length]) catch return error.TypeError;
        if (codepoint <= 0xffff) {
            units[out] = @intCast(codepoint);
            out += 1;
        } else {
            const scalar = codepoint - 0x10000;
            units[out] = @intCast(0xd800 + (scalar >> 10));
            units[out + 1] = @intCast(0xdc00 + (scalar & 0x3ff));
            out += 2;
        }
        index += length;
    }
    return units;
}

fn stringResult(local: *const js.Local, value: []const u8, kind: idl.binding.ConversionKind) idl.binding.Error!idl.binding.NativeValue {
    const units = try utf8ToUtf16(local, value);
    return .{ .kind = kind, .value = if (kind == .dom_string) .{ .dom_string = units } else .{ .usv_string = units } };
}

fn nativeConstruct(userdata: *anyopaque, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const state: *ConstructorState = @ptrCast(@alignCast(userdata));
    if (arguments.len != 2) return error.TypeError;
    const url = switch (arguments[0].value) {
        .usv_string => |value| try utf16ToUtf8(state.adapter.local, value),
        else => return error.TypeError,
    };
    const base_units = switch (arguments[1].value) {
        .usv_string => |value| value,
        else => return error.TypeError,
    };
    const base = switch (arguments[1].presence) {
        .defaulted, .omitted => null,
        .explicit => try utf16ToUtf8(state.adapter.local, base_units),
    };
    const instance = URL.initParsed(url, base, &state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err);
    const object = state.adapter.local.mapZigInstanceToJs(state.this_handle, instance) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .object, .value = .{ .object = state.adapter.toBindingValue(object.toValue()) } };
}

fn requireInstance(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!*InstanceState {
    const state: *InstanceState = @ptrCast(@alignCast(userdata));
    try state.adapter.requireBrand(URL, receiver);
    return state;
}

fn nativeStringGetter(userdata: *anyopaque, receiver: idl.binding.Value, comptime getter: anytype, kind: idl.binding.ConversionKind) idl.binding.Error!idl.binding.NativeValue {
    const state = try requireInstance(userdata, receiver);
    const value = getter(state.instance, &state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err);
    return stringResult(state.adapter.local, value, kind);
}

fn nativeGetHref(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, struct {
        fn get(instance: *URL, exec: *const Execution) ![]const u8 {
            return instance.toString(exec);
        }
    }.get, .usv_string);
}
fn nativeGetProtocol(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, struct {
        fn get(instance: *URL, _: *const Execution) ![]const u8 {
            return instance.getProtocol();
        }
    }.get, .usv_string);
}
fn nativeGetUsername(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, struct {
        fn get(instance: *URL, _: *const Execution) ![]const u8 {
            return instance.getUsername();
        }
    }.get, .usv_string);
}
fn nativeGetPassword(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, struct {
        fn get(instance: *URL, _: *const Execution) ![]const u8 {
            return instance.getPassword();
        }
    }.get, .usv_string);
}
fn nativeGetHost(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, struct {
        fn get(instance: *URL, _: *const Execution) ![]const u8 {
            return instance.getHost();
        }
    }.get, .usv_string);
}
fn nativeGetHostname(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, struct {
        fn get(instance: *URL, _: *const Execution) ![]const u8 {
            return instance.getHostname();
        }
    }.get, .usv_string);
}
fn nativeGetPort(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, struct {
        fn get(instance: *URL, _: *const Execution) ![]const u8 {
            return instance.getPort();
        }
    }.get, .usv_string);
}
fn nativeGetPathname(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, URL.getPathname, .usv_string);
}
fn nativeGetSearch(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, URL.getSearch, .usv_string);
}
fn nativeGetHash(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, struct {
        fn get(instance: *URL, _: *const Execution) ![]const u8 {
            return instance.getHash();
        }
    }.get, .usv_string);
}
fn nativeGetOrigin(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    return nativeStringGetter(userdata, receiver, URL.getOrigin, .usv_string);
}

fn nativeSet(userdata: *anyopaque, receiver: idl.binding.Value, value: *const idl.binding.NativeValue, comptime setter: anytype, comptime needs_exec: bool) idl.binding.Error!void {
    const state = try requireInstance(userdata, receiver);
    if (value.kind != .usv_string) return error.TypeError;
    const units = value.value.usv_string;
    const bytes = try utf16ToUtf8(state.adapter.local, units);
    if (needs_exec) setter(state.instance, bytes, &state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err) else setter(state.instance, bytes) catch |err| return WebIDLAdapter.conversionFailure(err);
}
fn nativeSetHref(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setHref, true);
}
fn nativeSetProtocol(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setProtocol, false);
}
fn nativeSetUsername(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setUsername, false);
}
fn nativeSetPassword(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setPassword, false);
}
fn nativeSetHost(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setHost, false);
}
fn nativeSetHostname(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setHostname, false);
}
fn nativeSetPort(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setPort, false);
}
fn nativeSetPathname(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setPathname, false);
}
fn nativeSetSearch(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setSearch, true);
}
fn nativeSetHash(userdata: *anyopaque, r: idl.binding.Value, v: *const idl.binding.NativeValue) idl.binding.Error!void {
    return nativeSet(userdata, r, v, URL.setHash, false);
}

fn nativeToString(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    _ = arguments;
    const state = try requireInstance(userdata, receiver);
    return stringResult(state.adapter.local, state.instance.toString(&state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err), .dom_string);
}
fn nativeToJSON(userdata: *anyopaque, receiver: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    _ = arguments;
    const state = try requireInstance(userdata, receiver);
    return stringResult(state.adapter.local, state.instance.toString(&state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err), .usv_string);
}
fn nativeGetSearchParams(userdata: *anyopaque, receiver: idl.binding.Value) idl.binding.Error!idl.binding.NativeValue {
    const state = try requireInstance(userdata, receiver);
    const params = state.instance.getSearchParams(&state.adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err);
    const object = state.adapter.local.mapZigInstanceToJs(null, params) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .interface, .value = .{ .interface = .{ .value = state.adapter.toBindingValue(object.toValue()) } } };
}

fn nativeCanParse(userdata: *anyopaque, _: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const adapter: *WebIDLAdapter = @ptrCast(@alignCast(userdata));
    if (arguments.len != 2) return error.TypeError;
    const url = switch (arguments[0].value) {
        .usv_string => |value| try utf16ToUtf8(adapter.local, value),
        else => return error.TypeError,
    };
    const base_units = switch (arguments[1].value) {
        .usv_string => |value| value,
        else => return error.TypeError,
    };
    const base = switch (arguments[1].presence) {
        .defaulted, .omitted => null,
        .explicit => try utf16ToUtf8(adapter.local, base_units),
    };
    const result = Backend.canParse(url, base) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .boolean, .value = .{ .boolean = result } };
}

fn nativeParse(userdata: *anyopaque, _: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const adapter: *WebIDLAdapter = @ptrCast(@alignCast(userdata));
    if (arguments.len != 2) return error.TypeError;
    const url = switch (arguments[0].value) {
        .usv_string => |value| try utf16ToUtf8(adapter.local, value),
        else => return error.TypeError,
    };
    const base_units = switch (arguments[1].value) {
        .usv_string => |value| value,
        else => return error.TypeError,
    };
    const base = switch (arguments[1].presence) {
        .defaulted, .omitted => null,
        .explicit => try utf16ToUtf8(adapter.local, base_units),
    };
    const instance = URL.initParsed(url, base, &adapter.local.ctx.execution) catch |err| switch (err) {
        error.TypeError => return .{ .kind = .interface, .value = .null },
        else => return WebIDLAdapter.conversionFailure(err),
    };
    const object = adapter.local.mapZigInstanceToJs(null, instance) catch |err| return WebIDLAdapter.conversionFailure(err);
    return .{ .kind = .interface, .value = .{ .interface = .{ .value = adapter.toBindingValue(object.toValue()) } } };
}

fn nativeCreateObjectURL(userdata: *anyopaque, _: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const adapter: *WebIDLAdapter = @ptrCast(@alignCast(userdata));
    if (arguments.len != 1 or arguments[0].kind != .object) return error.TypeError;
    const blob_value = adapter.fromBindingValue(arguments[0].value.object);
    const blob = TaggedOpaque.fromJS(*Blob, blob_value.handle) catch return error.TypeError;
    const value = URL.createObjectURL(blob, &adapter.local.ctx.execution) catch |err| return WebIDLAdapter.conversionFailure(err);
    return stringResult(adapter.local, value, .dom_string);
}

fn nativeRevokeObjectURL(userdata: *anyopaque, _: idl.binding.Value, arguments: []const idl.binding.NativeValue) idl.binding.Error!idl.binding.NativeValue {
    const adapter: *WebIDLAdapter = @ptrCast(@alignCast(userdata));
    if (arguments.len != 1 or arguments[0].kind != .dom_string) return error.TypeError;
    const value = try utf16ToUtf8(adapter.local, arguments[0].value.dom_string);
    URL.revokeObjectURL(value, &adapter.local.ctx.execution);
    return .{ .kind = .undefined, .value = .{ .undefined = adapter.toBindingValue(.{ .local = adapter.local, .handle = adapter.local.isolate.initUndefined() }) } };
}

fn constructorCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    if (!info.isConstructCall()) {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    }
    var adapter = WebIDLAdapter.forInterface(URL, &caller.local);
    var state = ConstructorState{ .adapter = &adapter, .this_handle = info.getThis() };
    const host = adapter.host();
    const binding = generated.make_init(&host, @ptrCast(&state), caller.local.call_arena, nativeConstruct);
    const args = bindingArguments(&caller.local, info) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    const result = binding.invokeConstructor(args) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn instanceGetter(comptime makeBinding: anytype, comptime getter: idl.binding.NativeGetter, handle: ?*const js.v8.FunctionCallbackInfo) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(URL, &caller.local);
    const instance = TaggedOpaque.fromJS(*URL, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const host = adapter.host();
    const binding = makeBinding(&host, @ptrCast(&state), caller.local.call_arena, getter, null);
    const result = binding.getAttribute(receiverValue(&caller.local, info)) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn instanceSetter(comptime makeBinding: anytype, comptime getter: idl.binding.NativeGetter, comptime setter: idl.binding.NativeSetter, handle: ?*const js.v8.FunctionCallbackInfo) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(URL, &caller.local);
    const instance = TaggedOpaque.fromJS(*URL, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const host = adapter.host();
    const binding = makeBinding(&host, @ptrCast(&state), caller.local.call_arena, getter, setter);
    binding.setAttribute(receiverValue(&caller.local, info), adapter.toBindingValue(info.getArg(0, &caller.local))) catch |err| bindingFailure(&caller.local, info, err);
}

fn methodCallback(comptime makeBinding: anytype, comptime native: idl.binding.NativeMethod, handle: ?*const js.v8.FunctionCallbackInfo) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(URL, &caller.local);
    const instance = TaggedOpaque.fromJS(*URL, info.getThis()) catch {
        bindingFailure(&caller.local, info, error.TypeError);
        return;
    };
    var state = InstanceState{ .adapter = &adapter, .instance = instance };
    const host = adapter.host();
    const binding = makeBinding(&host, @ptrCast(&state), caller.local.call_arena, native);
    const args = bindingArguments(&caller.local, info) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    const result = binding.invokeMethod(receiverValue(&caller.local, info), args) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn staticCallback(comptime makeBinding: anytype, comptime native: idl.binding.NativeMethod, handle: ?*const js.v8.FunctionCallbackInfo) void {
    var caller: Caller = undefined;
    if (!caller.initFromHandle(handle)) return;
    defer caller.deinit();
    const info = Caller.FunctionCallbackInfo{ .handle = handle.? };
    var adapter = WebIDLAdapter.forInterface(URL, &caller.local);
    var state = adapter;
    const host = adapter.host();
    const binding = makeBinding(&host, @ptrCast(&state), caller.local.call_arena, native);
    const args = bindingArguments(&caller.local, info) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    const result = binding.invokeStaticMethod(args) catch |err| {
        bindingFailure(&caller.local, info, err);
        return;
    };
    info.getReturnValue().set(adapter.fromBindingValue(result));
}

fn hrefGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_href, nativeGetHref, handle);
}
fn protocolGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_protocol, nativeGetProtocol, handle);
}
fn usernameGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_username, nativeGetUsername, handle);
}
fn passwordGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_password, nativeGetPassword, handle);
}
fn hostGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_host, nativeGetHost, handle);
}
fn hostnameGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_hostname, nativeGetHostname, handle);
}
fn portGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_port, nativeGetPort, handle);
}
fn pathnameGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_pathname, nativeGetPathname, handle);
}
fn searchGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_search, nativeGetSearch, handle);
}
fn hashGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_hash, nativeGetHash, handle);
}
fn originGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_origin, nativeGetOrigin, handle);
}
fn searchParamsGetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceGetter(generated.make_searchParams, nativeGetSearchParams, handle);
}
fn hrefSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_href, nativeGetHref, nativeSetHref, handle);
}
fn protocolSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_protocol, nativeGetProtocol, nativeSetProtocol, handle);
}
fn usernameSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_username, nativeGetUsername, nativeSetUsername, handle);
}
fn passwordSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_password, nativeGetPassword, nativeSetPassword, handle);
}
fn hostSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_host, nativeGetHost, nativeSetHost, handle);
}
fn hostnameSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_hostname, nativeGetHostname, nativeSetHostname, handle);
}
fn portSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_port, nativeGetPort, nativeSetPort, handle);
}
fn pathnameSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_pathname, nativeGetPathname, nativeSetPathname, handle);
}
fn searchSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_search, nativeGetSearch, nativeSetSearch, handle);
}
fn hashSetter(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    instanceSetter(generated.make_hash, nativeGetHash, nativeSetHash, handle);
}

fn toStringCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    methodCallback(generated.make_stringifier, nativeToString, handle);
}
fn toJSONCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    methodCallback(generated.make_toJSON, nativeToJSON, handle);
}
fn canParseCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    staticCallback(generated.make_canParse, nativeCanParse, handle);
}
fn parseCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    staticCallback(generated.make_parse, nativeParse, handle);
}
fn createObjectURLCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    staticCallback(generated.make_createObjectURL, nativeCreateObjectURL, handle);
}
fn revokeObjectURLCallback(handle: ?*const js.v8.FunctionCallbackInfo) callconv(.c) void {
    staticCallback(generated.make_revokeObjectURL, nativeRevokeObjectURL, handle);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(URL);
    pub const Meta = struct {
        pub const name = "URL";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const constructor = js.bridge.Constructor{ .arity = 2, .func = constructorCallback };
    pub const canParse = js.bridge.Function{ .static = true, .arity = 2, .func = canParseCallback };
    pub const parse = js.bridge.Function{ .static = true, .arity = 2, .func = parseCallback };
    pub const createObjectURL = js.bridge.Function{ .static = true, .arity = 1, .func = createObjectURLCallback };
    pub const revokeObjectURL = js.bridge.Function{ .static = true, .arity = 1, .func = revokeObjectURLCallback };
    pub const toString = js.bridge.Function{ .static = false, .arity = 0, .func = toStringCallback };
    pub const toJSON = js.bridge.Function{ .static = false, .arity = 0, .func = toJSONCallback };
    pub const href = js.bridge.Accessor{ .getter = hrefGetter, .setter = hrefSetter };
    pub const protocol = js.bridge.Accessor{ .getter = protocolGetter, .setter = protocolSetter };
    pub const username = js.bridge.Accessor{ .getter = usernameGetter, .setter = usernameSetter };
    pub const password = js.bridge.Accessor{ .getter = passwordGetter, .setter = passwordSetter };
    pub const host = js.bridge.Accessor{ .getter = hostGetter, .setter = hostSetter };
    pub const hostname = js.bridge.Accessor{ .getter = hostnameGetter, .setter = hostnameSetter };
    pub const port = js.bridge.Accessor{ .getter = portGetter, .setter = portSetter };
    pub const pathname = js.bridge.Accessor{ .getter = pathnameGetter, .setter = pathnameSetter };
    pub const search = js.bridge.Accessor{ .getter = searchGetter, .setter = searchSetter };
    pub const hash = js.bridge.Accessor{ .getter = hashGetter, .setter = hashSetter };
    pub const origin = js.bridge.Accessor{ .getter = originGetter };
    pub const searchParams = js.bridge.Accessor{ .getter = searchParamsGetter };
};

const testing = @import("../../testing/testing.zig");
test "WebApi: URL" {
    try testing.htmlRunner("regression/url_generated_binding.html", .{});
}

test "WebApi: Rust URL parser migration" {
    try testing.htmlRunner("regression/rust_url_backend.html", .{});
}

test "WebApi: Rust URL component setter conversion" {
    try testing.htmlRunner("regression/rust_url_setters.html", .{});
}
