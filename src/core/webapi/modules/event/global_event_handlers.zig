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
const assert = @import("../../../../support/assert.zig").assert;

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

const EventTarget = @import("EventTarget.zig");

const IS_DEBUG = @import("builtin").optimize == .debug;

const Key = struct {
    target: *EventTarget,
    handler: Handler,

    /// Fuses `target` pointer and `handler` enum; used at hashing.
    /// NEVER use a fusion to retrieve a pointer back. Portability is not guaranteed.
    /// See `Context.hash`.
    fn fuse(self: *const Key) u64 {
        // Check if we have 3 bits available from alignment of 8.
        if (comptime IS_DEBUG) {
            assert(@alignOf(EventTarget) == 8, "Key.fuse: incorrect alignment", .{
                .event_target_alignment = @alignOf(EventTarget),
            });
        }

        const ptr = @intFromPtr(self.target) >> 3;
        if (comptime IS_DEBUG) {
            assert(ptr < (1 << 57), "Key.fuse: pointer overflow", .{ .ptr = ptr });
        }
        return ptr | (@as(u64, @backingInt(self.handler)) << 57);
    }
};

const Context = struct {
    pub fn hash(_: @This(), key: Key) u64 {
        return std.hash.int(key.fuse());
    }

    pub fn eql(_: @This(), a: Key, b: Key) bool {
        return a.fuse() == b.fuse();
    }
};

pub const Lookup = std.HashMapUnmanaged(
    Key,
    js.Function.Global,
    Context,
    std.hash_map.default_max_load_percentage,
);

/// Enum of known event listeners; increasing the size of it (u7)
/// can cause `Key` to behave incorrectly.
pub const Handler = enum(u7) {
    onabort,
    onanimationcancel,
    onanimationend,
    onanimationiteration,
    onanimationstart,
    onauxclick,
    onbeforeinput,
    onbeforematch,
    onbeforetoggle,
    onblur,
    oncancel,
    oncanplay,
    oncanplaythrough,
    onchange,
    onclick,
    onclose,
    oncommand,
    oncontentvisibilityautostatechange,
    oncontextlost,
    oncontextmenu,
    oncontextrestored,
    oncopy,
    oncuechange,
    oncut,
    ondblclick,
    ondrag,
    ondragend,
    ondragenter,
    ondragexit,
    ondragleave,
    ondragover,
    ondragstart,
    ondrop,
    ondurationchange,
    onemptied,
    onended,
    onerror,
    onfocus,
    onformdata,
    onfullscreenchange,
    onfullscreenerror,
    ongotpointercapture,
    oninput,
    oninvalid,
    onkeydown,
    onkeypress,
    onkeyup,
    onload,
    onloadeddata,
    onloadedmetadata,
    onloadstart,
    onlostpointercapture,
    onmousedown,
    onmousemove,
    onmouseout,
    onmouseover,
    onmouseup,
    onpaste,
    onpause,
    onplay,
    onplaying,
    onpointercancel,
    onpointerdown,
    onpointerenter,
    onpointerleave,
    onpointerlockchange,
    onpointerlockerror,
    onpointermove,
    onpointerout,
    onpointerover,
    onpointerrawupdate,
    onpointerup,
    onprogress,
    onratechange,
    onreset,
    onresize,
    onscroll,
    onscrollend,
    onsecuritypolicyviolation,
    onseeked,
    onseeking,
    onselect,
    onselectionchange,
    onselectstart,
    onslotchange,
    onstalled,
    onsubmit,
    onsuspend,
    ontimeupdate,
    ontouchcancel,
    ontouchend,
    ontouchmove,
    ontouchstart,
    ontoggle,
    ontransitioncancel,
    ontransitionend,
    ontransitionrun,
    ontransitionstart,
    onvolumechange,
    onwaiting,
    onwheel,
};

/// Event handler IDL attribute of `T`, stored with the element handlers so that
/// dispatch finds it along the propagation path.
pub fn Attribute(comptime T: type, comptime handler: Handler) type {
    return struct {
        pub fn get(self: *T, frame: *Frame) ?js.Function.Global {
            return frame._event_target_attr_listeners.get(.{ .target = self.asEventTarget(), .handler = handler });
        }

        /// Assigning anything that is not a function clears the handler.
        pub fn set(self: *T, value: ?Setter, frame: *Frame) !void {
            const key: Key = .{ .target = self.asEventTarget(), .handler = handler };
            if (value) |v| switch (v) {
                .func => |func| return frame._event_target_attr_listeners.put(frame.arena, key, func),
                .anything => {},
            };
            _ = frame._event_target_attr_listeners.remove(key);
        }
    };
}

pub const Setter = union(enum) {
    func: js.Function.Global,
    anything: js.Value,
};

const typeToHandler = std.StaticStringMap(Handler).initComptime(blk: {
    const info = @typeInfo(Handler).@"enum";
    var entries: [info.field_names.len]struct { []const u8, Handler } = undefined;
    for (info.field_names, info.field_values, 0..) |name, value, i| {
        entries[i] = .{ name[2..], @fromBackingInt(@intCast(value)) };
    }
    break :blk entries;
});

pub fn fromEventType(typ: []const u8) ?Handler {
    return typeToHandler.get(typ);
}

pub fn fromAttributeName(name: []const u8) ?Handler {
    if (!std.mem.startsWith(u8, name, "on")) return null;
    return typeToHandler.get(name[2..]);
}

const testing = @import("../../../../testing/testing.zig");
test "GlobalEventHandlers: event type and attribute lookup" {
    try testing.expectEqual(.onabort, fromEventType("abort"));
    try testing.expectEqual(.onselect, fromEventType("select"));
    try testing.expectEqual(null, fromEventType(""));
    try testing.expectEqual(null, fromEventType("unknown"));
    try testing.expectEqual(.onclick, fromAttributeName("onclick"));
    try testing.expectEqual(.oninput, fromAttributeName("oninput"));
    try testing.expectEqual(null, fromAttributeName("click"));
    try testing.expectEqual(null, fromAttributeName("onunknown"));
}
