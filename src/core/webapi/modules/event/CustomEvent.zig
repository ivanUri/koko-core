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
const Page = @import("../../../browser/Page.zig");
const Frame = @import("../../../browser/Frame.zig");

const Event = @import("../base/Event.zig");

const String = @import("../../../../support/string.zig").String;
const Allocator = std.mem.Allocator;

const CustomEvent = @This();

_proto: *Event,
_detail: ?js.Value.Temp = null,
_arena: Allocator,

const CustomEventOptions = struct {
    detail: ?js.Value.Temp = null,
};

const Options = Event.inheritOptions(CustomEvent, CustomEventOptions);

// Keep detail borrowed during dictionary conversion. Only persist it after
// all getters succeeded; release the temporary handle if event creation fails.
const InitFields = struct {
    bubbles: bool = false,
    cancelable: bool = false,
    composed: bool = false,
    detail: ?js.Value = null,
};
const InitDictionary = js.WebIDLDictionary.Argument(InitFields, &.{ Event.InitDictionaryFields, &.{"detail"} });

fn initWebIDL(typ: []const u8, opts: ?InitDictionary, page: *Page) !*CustomEvent {
    const fields = if (opts) |arg| arg.value else InitFields{};
    const detail = if (fields.detail) |value| try value.temp() else null;
    errdefer if (detail) |handle| handle.release();
    return init(typ, .{
        .bubbles = fields.bubbles,
        .cancelable = fields.cancelable,
        .composed = fields.composed,
        .detail = detail,
    }, page);
}

pub fn init(typ: []const u8, opts_: ?Options, page: *Page) !*CustomEvent {
    const arena = try page.getArena(.tiny, "CustomEvent");
    errdefer page.releaseArena(arena);
    const type_string = try String.init(arena, typ, .{});

    const opts = opts_ orelse Options{};
    const event = try page.factory.event(
        arena,
        type_string,
        CustomEvent{
            ._arena = arena,
            ._proto = undefined,
            ._detail = opts.detail,
        },
    );

    Event.populatePrototypes(event, opts, false);
    return event;
}

pub fn initCustomEvent(
    self: *CustomEvent,
    event_string: []const u8,
    bubbles: ?bool,
    cancelable: ?bool,
    detail_: ?js.Value.Temp,
) !void {
    // This function can only be called after the constructor has called.
    // So we assume proto is initialized already by constructor.
    self._proto._type_string = try String.init(self._proto._arena, event_string, .{});
    self._proto._bubbles = bubbles orelse false;
    self._proto._cancelable = cancelable orelse false;
    // Detail is stored separately.
    self._detail = detail_;
}

pub fn deinit(self: *CustomEvent, page: *Page) void {
    if (self._detail) |d| {
        d.release();
    }
    self._proto.deinit(page);
}

pub fn releaseRef(self: *CustomEvent, page: *Page) void {
    self._proto._rc.release(self, page);
}

pub fn acquireRef(self: *CustomEvent) void {
    self._proto.acquireRef();
}

pub fn asEvent(self: *CustomEvent) *Event {
    return self._proto;
}

pub fn getDetail(self: *const CustomEvent) ?js.Value.Temp {
    return self._detail;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(CustomEvent);

    pub const Meta = struct {
        pub const name = "CustomEvent";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const constructor = bridge.constructor(CustomEvent.initWebIDL, .{});
    pub const detail = bridge.accessor(CustomEvent.getDetail, null, .{});
    pub const initCustomEvent = bridge.function(CustomEvent.initCustomEvent, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: CustomEvent" {
    try testing.htmlRunner("event/custom_event.html", .{});
}
