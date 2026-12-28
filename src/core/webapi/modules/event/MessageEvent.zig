//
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

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Page = @import("../../../browser/Page.zig");
const Execution = js.Execution;

const Event = @import("Event.zig");
const MessagePort = @import("MessagePort.zig");
const Window = @import("../html/Window.zig");

const String = @import("../../../../support/string.zig").String;
const Allocator = std.mem.Allocator;

const MessageEvent = @This();

_proto: *Event,
_data: ?Data = null,
_origin: []const u8 = "",
_last_event_id: []const u8 = "",
_source: ?*Window = null,
/// Window whose realm receives this event. `source` is a WindowProxy as seen
/// from this browsing context, not from the source object's relevant realm.
_source_context: ?*Window = null,
_source_value: ?js.Value.Temp = null,
_ports: []const *MessagePort = &.{},

const MessageEventOptions = struct {
    data: ?Data = null,
    origin: ?[]const u8 = null,
    last_event_id: ?[]const u8 = null,
    source: ?*Window = null,
    source_context: ?*Window = null,
    source_value: ?js.Value.Temp = null,
    ports: []const *MessagePort = &.{},
};

pub const Data = union(enum) {
    value: js.Value.Temp,
    string: []const u8,
    arraybuffer: js.ArrayBuffer,
    blob: *@import("../fileapi/Blob.zig"),
};

const Options = Event.inheritOptions(MessageEvent, MessageEventOptions);

pub fn init(typ: []const u8, opts_: ?Options, page: *Page) !*MessageEvent {
    const arena = try page.getArena(.small, "MessageEvent");
    errdefer page.releaseArena(arena);
    const type_string = try String.init(arena, typ, .{});
    return initWithTrusted(arena, type_string, opts_, false, page);
}

pub fn initTrusted(typ: String, opts_: ?Options, page: *Page) !*MessageEvent {
    const arena = try page.getArena(.small, "MessageEvent.trusted");
    errdefer page.releaseArena(arena);
    return initWithTrusted(arena, typ, opts_, true, page);
}

fn initWithTrusted(arena: Allocator, typ: String, opts_: ?Options, trusted: bool, page: *Page) !*MessageEvent {
    const opts = opts_ orelse Options{};

    const event = try page.factory.event(
        arena,
        typ,
        MessageEvent{
            ._proto = undefined,
            ._data = opts.data,
            ._origin = if (opts.origin) |str| try arena.dupe(u8, str) else "",
            ._last_event_id = if (opts.last_event_id) |str| try arena.dupe(u8, str) else "",
            ._source = opts.source,
            ._source_context = opts.source_context,
            ._source_value = opts.source_value,
            ._ports = opts.ports,
        },
    );

    Event.populatePrototypes(event, opts, trusted);
    return event;
}

pub fn deinit(self: *MessageEvent, page: *Page) void {
    if (self._data) |d| {
        switch (d) {
            .value => |js_val| js_val.release(),
            .blob => |blob| blob.releaseRef(page),
            .string, .arraybuffer => {},
        }
    }
    if (self._source_value) |value| value.release();
    self._proto.deinit(page);
}

pub fn acquireRef(self: *MessageEvent) void {
    self._proto.acquireRef();
}

pub fn releaseRef(self: *MessageEvent, page: *Page) void {
    self._proto._rc.release(self, page);
}

pub fn asEvent(self: *MessageEvent) *Event {
    return self._proto;
}

pub fn getData(self: *const MessageEvent, exec: *const Execution) js.Value {
    const local = exec.context.local.?;
    const undefined_handle = local.isolate.initUndefined();
    const data = self._data orelse return .{ .local = local, .handle = undefined_handle };
    switch (data) {
        .value => |temp| return temp.local(local),
        .string => |s| return .{ .local = local, .handle = local.isolate.initStringHandle(s) },
        .arraybuffer => |ab| return local.zigValueToJs(ab, .{}) catch .{ .local = local, .handle = undefined_handle },
        .blob => |blob| {
            const obj = local.mapZigInstanceToJs(null, blob) catch return .{ .local = local, .handle = undefined_handle };
            return obj.toValue();
        },
    }
}

pub fn getOrigin(self: *const MessageEvent) []const u8 {
    return self._origin;
}

pub fn getLastEventId(self: *const MessageEvent) []const u8 {
    return self._last_event_id;
}

pub fn getSource(self: *const MessageEvent, exec: *const js.Execution) ?js.Value {
    const local = exec.context.local orelse return null;
    if (self._source_value) |value| return value.local(local);
    const source = self._source orelse return null;
    // A window source is only ever set on events delivered to a window.
    const receiver = self._source_context orelse switch (exec.context.global) {
        .frame => |frame| frame.window,
        .worker => |wgs| wgs._worker._frame.window,
    };
    return local.zigValueToJs(Window.Access.init(receiver, source), .{}) catch null;
}

pub fn getPorts(self: *const MessageEvent) []*MessagePort {
    return @constCast(self._ports);
}

pub fn initMessageEvent(
    self: *MessageEvent,
    typ: []const u8,
    bubbles: ?bool,
    cancelable: ?bool,
    data_: ?js.Value.Temp,
    origin: []const u8,
    last_event_id: []const u8,
    source: ?*Window,
    ports: []const *MessagePort,
) !void {
    try self._proto.initEvent(typ, bubbles, cancelable);
    if (self._data) |old| if (old == .value) old.value.release();
    self._data = if (data_) |data| .{ .value = data } else null;
    self._origin = try self._proto._arena.dupe(u8, origin);
    self._last_event_id = try self._proto._arena.dupe(u8, last_event_id);
    self._source = source;
    self._source_context = null;
    self._ports = ports;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(MessageEvent);

    pub const Meta = struct {
        pub const name = "MessageEvent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(MessageEvent.init, .{});
    pub const data = bridge.accessor(MessageEvent.getData, null, .{});
    pub const origin = bridge.accessor(MessageEvent.getOrigin, null, .{});
    pub const lastEventId = bridge.accessor(MessageEvent.getLastEventId, null, .{});
    pub const source = bridge.accessor(MessageEvent.getSource, null, .{});
    pub const ports = bridge.accessor(MessageEvent.getPorts, null, .{});
    pub const initMessageEvent = bridge.function(MessageEvent.initMessageEvent, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: MessageEvent" {
    try testing.htmlRunner("event/message.html", .{});
}
