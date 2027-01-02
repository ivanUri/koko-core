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

// zlint-disable unused-decls
const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const EventTarget = @import("../event/EventTarget.zig");
const MediaQueryEval = @import("MediaQueryEval.zig");

const MediaQueryList = @This();

_proto: *EventTarget,
_media: []const u8,
_on_change: ?js.Function.Global = null,

pub fn deinit(self: *MediaQueryList) void {
    _ = self;
}

pub fn asEventTarget(self: *MediaQueryList) *EventTarget {
    return self._proto;
}

pub fn getMedia(self: *const MediaQueryList) []const u8 {
    return self._media;
}

fn colorSchemeFromProfile(frame: *Frame) MediaQueryEval.Viewport.ColorScheme {
    return if (frame.prefersDarkScheme()) .dark else .light;
}

/// Evaluate a media query against the current frame viewport.
///
/// CSSMediaRule.matches and MediaQueryList.matches are two views of the same
/// media-query state. Keep viewport construction here so both APIs observe
/// identical width, device, color-scheme, and gamut semantics.
pub fn matchesForFrame(query: []const u8, frame: *Frame) bool {
    return MediaQueryEval.matches(query, viewportForFrame(frame));
}

/// The media environment both the DOM APIs and the cascade evaluate against.
pub fn viewportForFrame(frame: *Frame) MediaQueryEval.Viewport {
    const profile = frame.identityProfile();
    const screen = profile.screen;
    // CSS media `width`/`height` are the *viewport* (window.inner*), not the
    // monitor (screen.*). Using screen width (e.g. 1680) while the layout
    // viewport is 1440 breaks responsive branches and SSR/client hydration.
    return .{
        .width_px = profile.window.inner_width,
        .height_px = profile.window.inner_height,
        .device_width_px = screen.width,
        .device_height_px = screen.height,
        .device_pixel_ratio = screen.device_pixel_ratio,
        .color_scheme = colorSchemeFromProfile(frame),
        .color_gamut = .p3,
    };
}

pub fn getMatches(self: *const MediaQueryList, frame: *Frame) bool {
    return matchesForFrame(self._media, frame);
}

// Legacy aliases share the real EventTarget listener registry, including
// deduplication and removal by either the legacy or the modern API.
// Automatic viewport/media change delivery is a separate lifecycle task.
pub fn addListener(self: *MediaQueryList, callback: ?EventTarget.EventListenerCallback, exec: *js.Execution) !void {
    try self._proto.addEventListener("change", callback, null, exec);
}

pub fn removeListener(self: *MediaQueryList, callback: ?EventTarget.EventListenerCallback, exec: *js.Execution) !void {
    try self._proto.removeEventListener("change", callback, null, exec);
}

pub fn getOnChange(self: *const MediaQueryList) ?js.Function.Global {
    return self._on_change;
}

pub fn setOnChange(self: *MediaQueryList, callback: ?js.Function.Global) void {
    self._on_change = callback;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(MediaQueryList);

    pub const Meta = struct {
        pub const name = "MediaQueryList";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const media = bridge.accessor(MediaQueryList.getMedia, null, .{});
    pub const matches = bridge.accessor(MediaQueryList.getMatches, null, .{});
    pub const addListener = bridge.function(MediaQueryList.addListener, .{ .length = 1 });
    pub const removeListener = bridge.function(MediaQueryList.removeListener, .{ .length = 1 });
    pub const onchange = bridge.accessor(MediaQueryList.getOnChange, MediaQueryList.setOnChange, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: MediaQueryList" {
    try testing.htmlRunner("css/media_query_list.html", .{});
}

test "WebApi: MediaQueryList legacy listener aliases" {
    try testing.htmlRunner("regression/media_query_list_listeners.html", .{});
}

test "WebApi: cascade and matchMedia share one media environment" {
    try testing.htmlRunner("regression/media_cascade.html", .{});
}

test "WebApi: cascade stylesheets delay window load" {
    try testing.htmlRunner("regression/stylesheet_blocks_load.html", .{});
}
