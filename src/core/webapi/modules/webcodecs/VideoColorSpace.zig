// Behaviour ported from Lightpanda (https://github.com/lightpanda-io/browser),
// Copyright (C) 2023-2026 Lightpanda (Selecy SAS), AGPL-3.0.
// https://w3c.github.io/webcodecs/#videocolorspace
const std = @import("std");
const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");

const VideoColorSpace = @This();

pub const Primaries = enum { bt709, bt470bg, smpte170m, bt2020, smpte432 };
pub const Transfer = enum { bt709, smpte170m, @"iec61966-2-1", linear, pq, hlg };
pub const Matrix = enum { rgb, bt709, bt470bg, smpte170m, @"bt2020-ncl" };

_primaries: ?Primaries = null,
_transfer: ?Transfer = null,
_matrix: ?Matrix = null,
_full_range: ?bool = null,

/// VideoColorSpaceInit
pub const Init = struct {
    fullRange: ?bool = null,
    matrix: ?[]const u8 = null,
    primaries: ?[]const u8 = null,
    transfer: ?[]const u8 = null,
};

fn parse(comptime E: type, value: ?[]const u8) !?E {
    const text = value orelse return null;
    return std.meta.stringToEnum(E, text) orelse error.TypeError;
}

pub fn init(init_: ?Init, frame: *Frame) !*VideoColorSpace {
    const options = init_ orelse Init{};
    return frame._factory.create(VideoColorSpace{
        ._primaries = try parse(Primaries, options.primaries),
        ._transfer = try parse(Transfer, options.transfer),
        ._matrix = try parse(Matrix, options.matrix),
        ._full_range = options.fullRange,
    });
}

pub fn getPrimaries(self: *const VideoColorSpace) ?[]const u8 {
    return if (self._primaries) |value| @tagName(value) else null;
}

pub fn getTransfer(self: *const VideoColorSpace) ?[]const u8 {
    return if (self._transfer) |value| @tagName(value) else null;
}

pub fn getMatrix(self: *const VideoColorSpace) ?[]const u8 {
    return if (self._matrix) |value| @tagName(value) else null;
}

pub fn getFullRange(self: *const VideoColorSpace) ?bool {
    return self._full_range;
}

// Members in the lexicographic order WebIDL uses for dictionaries.
const Json = struct {
    fullRange: ?bool,
    matrix: ?[]const u8,
    primaries: ?[]const u8,
    transfer: ?[]const u8,

    pub const js_as_object = true;
};

pub fn toJSON(self: *const VideoColorSpace) Json {
    return .{
        .fullRange = self.getFullRange(),
        .matrix = self.getMatrix(),
        .primaries = self.getPrimaries(),
        .transfer = self.getTransfer(),
    };
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(VideoColorSpace);
    pub const Meta = struct {
        pub const name = "VideoColorSpace";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };
    pub const constructor = bridge.constructor(VideoColorSpace.init, .{});
    pub const primaries = bridge.accessor(VideoColorSpace.getPrimaries, null, .{});
    pub const transfer = bridge.accessor(VideoColorSpace.getTransfer, null, .{});
    pub const matrix = bridge.accessor(VideoColorSpace.getMatrix, null, .{});
    pub const fullRange = bridge.accessor(VideoColorSpace.getFullRange, null, .{});
    pub const toJSON = bridge.function(VideoColorSpace.toJSON, .{});
};
