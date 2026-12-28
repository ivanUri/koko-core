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
const color = @import("../../../browser/color.zig");
const DrawingState = @import("DrawingState.zig");
const Execution = js.Execution;

const CanvasGradient = @import("CanvasGradient.zig");
const CanvasPattern = @import("CanvasPattern.zig");
const ImageData = @import("ImageData.zig");
const TextMetrics = @import("TextMetrics.zig");
const LineDash = @import("LineDash.zig");
const OffscreenCanvas = @import("OffscreenCanvas.zig");

/// This class doesn't implement a `constructor`.
/// It can be obtained with a call to `OffscreenCanvas#getContext`.
/// https://developer.mozilla.org/en-US/docs/Web/API/OffscreenCanvasRenderingContext2D
const OffscreenCanvasRenderingContext2D = @This();
/// Reference to the OffscreenCanvas that created this context.
/// https://html.spec.whatwg.org/multipage/canvas.html#dom-offscreencanvasrenderingcontext2d-canvas
_canvas: *OffscreenCanvas,
/// Fill color.
_fill_style: color.RGBA = color.RGBA.Named.black,
_fill_pattern: ?CanvasPattern.Ref = null,
/// Current font (CSS font shorthand). See CanvasRenderingContext2D._font.
_font: []const u8 = "10px sans-serif",
_line_dash: []const f64 = &.{},
_line_dash_offset: f64 = 0.0,
_state: DrawingState = .{},

pub fn getFillStyle(self: *const OffscreenCanvasRenderingContext2D, exec: *const Execution) !CanvasPattern.Style {
    if (self._fill_pattern) |ref| return .{ .pattern = ref.pattern };
    var w = std.Io.Writer.Allocating.init(exec.call_arena);
    try self._fill_style.format(&w.writer);
    return .{ .color = w.written() };
}

pub fn setFillStyle(
    self: *OffscreenCanvasRenderingContext2D,
    value: js.Value,
) !void {
    if (value.isString() != null) {
        // An unparseable colour leaves the style unchanged.
        self._fill_style = color.RGBA.parse(try value.toStringSlice()) catch return;
        CanvasPattern.clear(&self._fill_pattern);
        return;
    }
    if (try CanvasPattern.assign(&self._fill_pattern, value)) return;
    const gradient = value.toZig(*CanvasGradient) catch return;
    if (gradient.firstColor()) |c| self._fill_style = c;
    CanvasPattern.clear(&self._fill_pattern);
}

pub fn getFont(self: *const OffscreenCanvasRenderingContext2D) []const u8 {
    return self._font;
}

pub fn getCanvas(self: *const OffscreenCanvasRenderingContext2D) *OffscreenCanvas {
    return self._canvas;
}

pub fn setFont(self: *OffscreenCanvasRenderingContext2D, value: []const u8, exec: *const Execution) !void {
    self._font = try exec.dupeString(value);
}

const WidthOrImageData = union(enum) {
    width: u32,
    image_data: *ImageData,
};

pub fn createImageData(
    _: *const OffscreenCanvasRenderingContext2D,
    width_or_image_data: WidthOrImageData,
    /// If `ImageData` variant preferred, this is null.
    maybe_height: ?u32,
    /// Can be used if width and height provided.
    maybe_settings: ?ImageData.ConstructorSettings,
    exec: *const Execution,
) !*ImageData {
    switch (width_or_image_data) {
        .width => |width| {
            const height = maybe_height orelse return error.TypeError;
            return ImageData.init(width, height, maybe_settings, exec);
        },
        .image_data => |image_data| {
            return ImageData.init(image_data._width, image_data._height, null, exec);
        },
    }
}

pub fn putImageData(_: *const OffscreenCanvasRenderingContext2D, _: *ImageData, _: f64, _: f64, _: ?f64, _: ?f64, _: ?f64, _: ?f64) void {}

/// Like the other drawing operations here, nothing is rasterized.
pub fn drawImage(_: *OffscreenCanvasRenderingContext2D, _: js.Value, _: f64, _: f64, _: ?f64, _: ?f64, _: ?f64, _: ?f64, _: ?f64, _: ?f64) void {}

pub fn getImageData(
    _: *const OffscreenCanvasRenderingContext2D,
    _: i32, // sx
    _: i32, // sy
    sw: i32,
    sh: i32,
    exec: *const Execution,
) !*ImageData {
    if (sw <= 0 or sh <= 0) {
        return error.IndexSizeError;
    }
    return ImageData.init(@intCast(sw), @intCast(sh), null, exec);
}

pub fn save(_: *OffscreenCanvasRenderingContext2D) void {}
pub fn restore(_: *OffscreenCanvasRenderingContext2D) void {}
pub fn scale(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64) void {}
pub fn rotate(_: *OffscreenCanvasRenderingContext2D, _: f64) void {}
pub fn translate(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64) void {}
pub fn transform(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64, _: f64, _: f64) void {}
pub fn setTransform(_: *OffscreenCanvasRenderingContext2D, _: ?f64, _: ?f64, _: ?f64, _: ?f64, _: ?f64, _: ?f64) void {}
pub fn resetTransform(_: *OffscreenCanvasRenderingContext2D) void {}
pub fn setStrokeStyle(_: *OffscreenCanvasRenderingContext2D, _: []const u8) void {}
pub fn getLineDash(self: *const OffscreenCanvasRenderingContext2D) []const f64 {
    return self._line_dash;
}
pub fn setLineDash(self: *OffscreenCanvasRenderingContext2D, segments: []const f64, exec: *const Execution) !void {
    self._line_dash = try LineDash.normalize(exec.arena, segments);
}
pub fn getLineDashOffset(self: *const OffscreenCanvasRenderingContext2D) f64 {
    return self._line_dash_offset;
}
pub fn setLineDashOffset(self: *OffscreenCanvasRenderingContext2D, value: f64) void {
    self._line_dash_offset = value;
}
pub fn clearRect(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64) void {}
pub fn fillRect(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64) void {}
pub fn strokeRect(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64) void {}
pub fn beginPath(_: *OffscreenCanvasRenderingContext2D) void {}
pub fn closePath(_: *OffscreenCanvasRenderingContext2D) void {}
pub fn moveTo(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64) void {}
pub fn lineTo(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64) void {}
pub fn quadraticCurveTo(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64) void {}
pub fn bezierCurveTo(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64, _: f64, _: f64) void {}
pub fn arc(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64, _: f64, _: ?bool) void {}
pub fn ellipse(
    _: *OffscreenCanvasRenderingContext2D,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: ?bool,
) void {}
pub fn arcTo(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64, _: f64) void {}
pub fn rect(_: *OffscreenCanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64) void {}
/// Compatibility implementation matching CanvasRenderingContext2D.roundRect.
/// The offscreen path engine is currently non-rasterizing, but applications
/// must be able to invoke the standard API without a TypeError.
pub fn roundRect(
    _: *OffscreenCanvasRenderingContext2D,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: ?js.Value,
) void {}
pub fn fill(_: *OffscreenCanvasRenderingContext2D) void {}
pub fn stroke(_: *OffscreenCanvasRenderingContext2D) void {}
pub fn clip(_: *OffscreenCanvasRenderingContext2D) void {}
pub fn fillText(_: *OffscreenCanvasRenderingContext2D, _: []const u8, _: f64, _: f64, _: ?f64) void {}
pub fn strokeText(_: *OffscreenCanvasRenderingContext2D, _: []const u8, _: f64, _: f64, _: ?f64) void {}
pub fn measureText(self: *OffscreenCanvasRenderingContext2D, text: []const u8, exec: *const Execution) !*TextMetrics {
    // Use heuristic measurement based on character counting and font size
    return TextMetrics.init(text, self._font, exec);
}

pub fn createPattern(_: *const OffscreenCanvasRenderingContext2D, image: js.Value, repetition: ?[]const u8, exec: *const Execution) !?*CanvasPattern {
    return CanvasPattern.create(image, repetition, exec);
}

pub fn createLinearGradient(
    _: *OffscreenCanvasRenderingContext2D,
    x0: f64,
    y0: f64,
    x1: f64,
    y1: f64,
    exec: *const Execution,
) !*CanvasGradient {
    return CanvasGradient.createLinear(x0, y0, x1, y1, exec);
}

pub fn createRadialGradient(
    _: *OffscreenCanvasRenderingContext2D,
    x0: f64,
    y0: f64,
    r0: f64,
    x1: f64,
    y1: f64,
    r1: f64,
    exec: *const Execution,
) !*CanvasGradient {
    return CanvasGradient.createRadial(x0, y0, r0, x1, y1, r1, exec);
}

pub fn createConicGradient(
    _: *OffscreenCanvasRenderingContext2D,
    start_angle: f64,
    x: f64,
    y: f64,
    exec: *const Execution,
) !*CanvasGradient {
    return CanvasGradient.createConic(start_angle, x, y, exec);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(OffscreenCanvasRenderingContext2D);

    pub const Meta = struct {
        pub const name = "OffscreenCanvasRenderingContext2D";

        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    const State = DrawingState.Accessors(OffscreenCanvasRenderingContext2D);

    pub const canvas = bridge.accessor(OffscreenCanvasRenderingContext2D.getCanvas, null, .{});
    pub const font = bridge.accessor(OffscreenCanvasRenderingContext2D.getFont, OffscreenCanvasRenderingContext2D.setFont, .{});
    pub const globalAlpha = bridge.accessor(State.getGlobalAlpha, State.setGlobalAlpha, .{});
    pub const globalCompositeOperation = bridge.accessor(State.getGlobalCompositeOperation, State.setGlobalCompositeOperation, .{});
    pub const strokeStyle = bridge.accessor(State.getStrokeStyle, State.setStrokeStyle, .{});
    pub const lineWidth = bridge.accessor(State.getLineWidth, State.setLineWidth, .{});
    pub const lineCap = bridge.accessor(State.getLineCap, State.setLineCap, .{});
    pub const lineJoin = bridge.accessor(State.getLineJoin, State.setLineJoin, .{});
    pub const miterLimit = bridge.accessor(State.getMiterLimit, State.setMiterLimit, .{});
    pub const lineDashOffset = bridge.accessor(OffscreenCanvasRenderingContext2D.getLineDashOffset, OffscreenCanvasRenderingContext2D.setLineDashOffset, .{});
    pub const textAlign = bridge.accessor(State.getTextAlign, State.setTextAlign, .{});
    pub const textBaseline = bridge.accessor(State.getTextBaseline, State.setTextBaseline, .{});

    pub const fillStyle = bridge.accessor(OffscreenCanvasRenderingContext2D.getFillStyle, OffscreenCanvasRenderingContext2D.setFillStyle, .{});
    pub const createImageData = bridge.function(OffscreenCanvasRenderingContext2D.createImageData, .{ .dom_exception = true });

    pub const putImageData = bridge.function(OffscreenCanvasRenderingContext2D.putImageData, .{ .noop = true });
    pub const drawImage = bridge.function(OffscreenCanvasRenderingContext2D.drawImage, .{ .length = 3, .noop = true });
    pub const getImageData = bridge.function(OffscreenCanvasRenderingContext2D.getImageData, .{ .dom_exception = true });
    pub const save = bridge.function(OffscreenCanvasRenderingContext2D.save, .{ .noop = true });
    pub const restore = bridge.function(OffscreenCanvasRenderingContext2D.restore, .{ .noop = true });
    pub const scale = bridge.function(OffscreenCanvasRenderingContext2D.scale, .{ .noop = true });
    pub const rotate = bridge.function(OffscreenCanvasRenderingContext2D.rotate, .{ .noop = true });
    pub const translate = bridge.function(OffscreenCanvasRenderingContext2D.translate, .{ .noop = true });
    pub const transform = bridge.function(OffscreenCanvasRenderingContext2D.transform, .{ .noop = true });
    pub const setTransform = bridge.function(OffscreenCanvasRenderingContext2D.setTransform, .{ .noop = true });
    pub const resetTransform = bridge.function(OffscreenCanvasRenderingContext2D.resetTransform, .{ .noop = true });
    pub const clearRect = bridge.function(OffscreenCanvasRenderingContext2D.clearRect, .{ .noop = true });
    pub const fillRect = bridge.function(OffscreenCanvasRenderingContext2D.fillRect, .{ .noop = true });
    pub const strokeRect = bridge.function(OffscreenCanvasRenderingContext2D.strokeRect, .{ .noop = true });
    pub const beginPath = bridge.function(OffscreenCanvasRenderingContext2D.beginPath, .{ .noop = true });
    pub const getLineDash = bridge.function(OffscreenCanvasRenderingContext2D.getLineDash, .{});
    pub const setLineDash = bridge.function(OffscreenCanvasRenderingContext2D.setLineDash, .{ .dom_exception = true });
    pub const closePath = bridge.function(OffscreenCanvasRenderingContext2D.closePath, .{ .noop = true });
    pub const moveTo = bridge.function(OffscreenCanvasRenderingContext2D.moveTo, .{ .noop = true });
    pub const lineTo = bridge.function(OffscreenCanvasRenderingContext2D.lineTo, .{ .noop = true });
    pub const quadraticCurveTo = bridge.function(OffscreenCanvasRenderingContext2D.quadraticCurveTo, .{ .noop = true });
    pub const bezierCurveTo = bridge.function(OffscreenCanvasRenderingContext2D.bezierCurveTo, .{ .noop = true });
    pub const arc = bridge.function(OffscreenCanvasRenderingContext2D.arc, .{ .noop = true });
    pub const ellipse = bridge.function(OffscreenCanvasRenderingContext2D.ellipse, .{ .noop = true });
    pub const arcTo = bridge.function(OffscreenCanvasRenderingContext2D.arcTo, .{ .noop = true });
    pub const roundRect = bridge.function(OffscreenCanvasRenderingContext2D.roundRect, .{ .noop = true });
    pub const shadowBlur = bridge.accessor(State.getShadowBlur, State.setShadowBlur, .{});
    pub const shadowColor = bridge.accessor(State.getShadowColor, State.setShadowColor, .{});
    pub const rect = bridge.function(OffscreenCanvasRenderingContext2D.rect, .{ .noop = true });
    pub const fill = bridge.function(OffscreenCanvasRenderingContext2D.fill, .{ .noop = true });
    pub const stroke = bridge.function(OffscreenCanvasRenderingContext2D.stroke, .{ .noop = true });
    pub const clip = bridge.function(OffscreenCanvasRenderingContext2D.clip, .{ .noop = true });
    pub const fillText = bridge.function(OffscreenCanvasRenderingContext2D.fillText, .{ .noop = true });
    pub const strokeText = bridge.function(OffscreenCanvasRenderingContext2D.strokeText, .{ .noop = true });
    pub const measureText = bridge.function(OffscreenCanvasRenderingContext2D.measureText, .{});
    pub const createPattern = bridge.function(OffscreenCanvasRenderingContext2D.createPattern, .{ .dom_exception = true });
    pub const createLinearGradient = bridge.function(OffscreenCanvasRenderingContext2D.createLinearGradient, .{});
    pub const createRadialGradient = bridge.function(OffscreenCanvasRenderingContext2D.createRadialGradient, .{ .dom_exception = true });
    pub const createConicGradient = bridge.function(OffscreenCanvasRenderingContext2D.createConicGradient, .{});
};
