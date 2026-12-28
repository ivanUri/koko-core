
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

// https://cookiestore.spec.whatwg.org/#CookieChangeEvent
const std = @import("std");

const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const String = @import("../../../../support/string.zig").String;

const Event = @import("Event.zig");
const CookieListItem = @import("../cookiestore/cookie_store.zig").CookieListItem;

const Allocator = std.mem.Allocator;

const CookieChangeEvent = @This();

_proto: *Event,
/// Both lists and their strings live on the event's arena.
_changed: []const CookieListItem,
_deleted: []const CookieListItem,

const CookieChangeEventOptions = struct {
    changed: ?[]const CookieListItem = null,
    deleted: ?[]const CookieListItem = null,
};

const Options = Event.inheritOptions(CookieChangeEvent, CookieChangeEventOptions);

pub fn init(typ: []const u8, _opts: ?Options, frame: *Frame) !*CookieChangeEvent {
    const arena = try frame.getArena(.tiny, "CookieChangeEvent");
    errdefer frame.releaseArena(arena);
    const type_string = try String.init(arena, typ, .{});
    const opts = _opts orelse Options{};
    return create(arena, type_string, opts, false, frame);
}

/// The user-agent "change" event for one jar mutation.
pub fn initTrusted(changed: []const CookieListItem, deleted: []const CookieListItem, frame: *Frame) !*CookieChangeEvent {
    const arena = try frame.getArena(.tiny, "CookieChangeEvent.trusted");
    errdefer frame.releaseArena(arena);
    return create(arena, .wrap("change"), Options{ .changed = changed, .deleted = deleted }, true, frame);
}

fn create(arena: Allocator, typ: String, opts: Options, trusted: bool, frame: *Frame) !*CookieChangeEvent {
    const event = try frame._factory.event(
        arena,
        typ,
        CookieChangeEvent{
            ._proto = undefined,
            ._changed = try dupeList(arena, opts.changed orelse &.{}),
            ._deleted = try dupeList(arena, opts.deleted orelse &.{}),
        },
    );

    Event.populatePrototypes(event, opts, trusted);
    return event;
}

fn dupeList(arena: Allocator, list: []const CookieListItem) ![]const CookieListItem {
    const copy = try arena.alloc(CookieListItem, list.len);
    for (copy, list) |*to, from| {
        to.* = try from.dupe(arena);
    }
    return copy;
}

pub fn asEvent(self: *CookieChangeEvent) *Event {
    return self._proto;
}

pub fn getChanged(self: *const CookieChangeEvent) []const CookieListItem {
    return self._changed;
}

pub fn getDeleted(self: *const CookieChangeEvent) []const CookieListItem {
    return self._deleted;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(CookieChangeEvent);

    pub const Meta = struct {
        pub const name = "CookieChangeEvent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(CookieChangeEvent.init, .{});
    pub const changed = bridge.accessor(CookieChangeEvent.getChanged, null, .{});
    // A deleted item has no value: serialize its null fields as undefined.
    pub const deleted = bridge.accessor(CookieChangeEvent.getDeleted, null, .{ .null_as_undefined = true });
};
