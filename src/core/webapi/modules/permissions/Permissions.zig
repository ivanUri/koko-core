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
const EventTarget = @import("../event/EventTarget.zig");

pub fn registerTypes() []const type {
    return &.{ Permissions, PermissionStatus };
}

const Permissions = @This();

// Padding to avoid zero-size struct pointer collisions
_pad: bool = false,

const QueryDescriptor = struct {
    name: []const u8,
};
pub fn permissionState(name: []const u8, frame: *Frame) []const u8 {
    if (frame._session.emulation) |em| {
        if (em.isPermissionGranted(name)) return "granted";
    }
    return switch (frame.loadedProfile().persona.permissionState(name)) {
        .granted => "granted",
        .prompt => "prompt",
        .denied => "denied",
        .unknown => "unknown",
    };
}

pub fn query(_: *const Permissions, qd: QueryDescriptor, exec: *const js.Execution) !js.Promise {
    // A worker shares its owning document's permission state, but the status
    // object and its promise belong to the calling realm.
    const frame = switch (exec.context.global) {
        .frame => |f| f,
        .worker => |wgs| wgs._worker._frame,
    };

    // PermissionStatus is an EventTarget: pages subscribe to "change" on it.
    const status = try exec._factory.eventTarget(PermissionStatus{
        ._proto = undefined,
        ._state = permissionState(qd.name, frame),
        ._name = try exec.arena.dupe(u8, qd.name),
    });
    return exec.context.local.?.resolvePromise(status);
}

pub const PermissionStatus = struct {
    _proto: *EventTarget,
    _name: []const u8,
    _state: []const u8,
    _on_change: ?js.Function.Global = null,

    pub fn asEventTarget(self: *PermissionStatus) *EventTarget {
        return self._proto;
    }

    fn getName(self: *const PermissionStatus) []const u8 {
        return self._name;
    }

    fn getState(self: *const PermissionStatus) []const u8 {
        return self._state;
    }

    fn getOnChange(self: *const PermissionStatus) ?js.Function.Global {
        return self._on_change;
    }

    fn setOnChange(self: *PermissionStatus, callback: ?js.Function.Global) void {
        self._on_change = callback;
    }

    pub const JsApi = struct {
        pub const bridge = js.Bridge(PermissionStatus);
        pub const Meta = struct {
            pub const name = "PermissionStatus";
            pub const prototype_chain = bridge.prototypeChain();
            pub var class_id: bridge.ClassId = undefined;
        };
        pub const name = bridge.accessor(getName, null, .{});
        pub const state = bridge.accessor(getState, null, .{});
        pub const onchange = bridge.accessor(getOnChange, setOnChange, .{});
    };
};

pub const JsApi = struct {
    pub const bridge = js.Bridge(Permissions);

    pub const Meta = struct {
        pub const name = "Permissions";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const empty_with_no_proto = true;
    };

    pub const query = bridge.function(Permissions.query, .{ .dom_exception = true });
};

test "WebApi: platform objects used by feature detection" {
    const testing = @import("../../../../testing/testing.zig");
    try testing.htmlRunner("regression/platform_behaviour.html", .{});
}
