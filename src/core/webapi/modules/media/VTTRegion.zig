// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.
// https://w3c.github.io/webvtt/#the-vttregion-interface
const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

const VTTRegion = @This();

_id: []const u8 = "",
_width: f64 = 100,
_lines: u32 = 3,
_region_anchor_x: f64 = 0,
_region_anchor_y: f64 = 100,
_viewport_anchor_x: f64 = 0,
_viewport_anchor_y: f64 = 100,
_scroll_up: bool = false,

pub fn init(frame: *Frame) !*VTTRegion {
    return frame._factory.create(VTTRegion{});
}

fn percentage(value: f64) !f64 {
    if (!std.math.isFinite(value)) return error.TypeError;
    if (value < 0 or value > 100) return error.IndexSizeError;
    return value;
}

pub fn getId(self: *const VTTRegion) []const u8 {
    return self._id;
}

pub fn setId(self: *VTTRegion, value: []const u8, frame: *Frame) !void {
    self._id = try frame.dupeString(value);
}

pub fn getLines(self: *const VTTRegion) u32 {
    return self._lines;
}

pub fn setLines(self: *VTTRegion, value: u32) void {
    self._lines = value;
}

pub fn getScroll(self: *const VTTRegion) []const u8 {
    return if (self._scroll_up) "up" else "";
}

/// An invalid enum value is ignored.
pub fn setScroll(self: *VTTRegion, value: []const u8) void {
    if (value.len == 0) self._scroll_up = false;
    if (std.mem.eql(u8, value, "up")) self._scroll_up = true;
}

pub fn getWidth(self: *const VTTRegion) f64 {
    return self._width;
}

pub fn setWidth(self: *VTTRegion, value: f64) !void {
    self._width = try percentage(value);
}

pub fn getRegionAnchorX(self: *const VTTRegion) f64 {
    return self._region_anchor_x;
}

pub fn setRegionAnchorX(self: *VTTRegion, value: f64) !void {
    self._region_anchor_x = try percentage(value);
}

pub fn getRegionAnchorY(self: *const VTTRegion) f64 {
    return self._region_anchor_y;
}

pub fn setRegionAnchorY(self: *VTTRegion, value: f64) !void {
    self._region_anchor_y = try percentage(value);
}

pub fn getViewportAnchorX(self: *const VTTRegion) f64 {
    return self._viewport_anchor_x;
}

pub fn setViewportAnchorX(self: *VTTRegion, value: f64) !void {
    self._viewport_anchor_x = try percentage(value);
}

pub fn getViewportAnchorY(self: *const VTTRegion) f64 {
    return self._viewport_anchor_y;
}

pub fn setViewportAnchorY(self: *VTTRegion, value: f64) !void {
    self._viewport_anchor_y = try percentage(value);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(VTTRegion);
    pub const Meta = struct {
        pub const name = "VTTRegion";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const constructor = bridge.constructor(VTTRegion.init, .{});
    pub const id = bridge.accessor(VTTRegion.getId, VTTRegion.setId, .{});
    pub const lines = bridge.accessor(VTTRegion.getLines, VTTRegion.setLines, .{});
    pub const scroll = bridge.accessor(VTTRegion.getScroll, VTTRegion.setScroll, .{});
    pub const width = bridge.accessor(VTTRegion.getWidth, VTTRegion.setWidth, .{});
    pub const regionAnchorX = bridge.accessor(VTTRegion.getRegionAnchorX, VTTRegion.setRegionAnchorX, .{});
    pub const regionAnchorY = bridge.accessor(VTTRegion.getRegionAnchorY, VTTRegion.setRegionAnchorY, .{});
    pub const viewportAnchorX = bridge.accessor(VTTRegion.getViewportAnchorX, VTTRegion.setViewportAnchorX, .{});
    pub const viewportAnchorY = bridge.accessor(VTTRegion.getViewportAnchorY, VTTRegion.setViewportAnchorY, .{});
};
