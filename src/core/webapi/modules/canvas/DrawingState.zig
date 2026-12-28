//! Canvas 2D drawing state shared by the on-screen and offscreen contexts.
//! Rendering does not use these values yet; they are kept so that script reads
//! back what it wrote and invalid values are ignored, as the HTML spec requires.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Execution = js.Execution;
const color = @import("../../../browser/color.zig");
const CanvasGradient = @import("CanvasGradient.zig");
const CanvasPattern = @import("CanvasPattern.zig");

const DrawingState = @This();

pub const LineCap = enum { butt, round, square };
pub const LineJoin = enum { round, bevel, miter };
pub const TextAlign = enum { start, end, left, right, center };
pub const TextBaseline = enum { top, hanging, middle, alphabetic, ideographic, bottom };

const composite_operations = std.StaticStringMap(void).initComptime(.{
    .{"source-over"},      .{"source-in"},      .{"source-out"},      .{"source-atop"},
    .{"destination-over"}, .{"destination-in"}, .{"destination-out"}, .{"destination-atop"},
    .{"lighter"},          .{"copy"},           .{"xor"},             .{"multiply"},
    .{"screen"},           .{"overlay"},        .{"darken"},          .{"lighten"},
    .{"color-dodge"},      .{"color-burn"},     .{"hard-light"},      .{"soft-light"},
    .{"difference"},       .{"exclusion"},      .{"hue"},             .{"saturation"},
    .{"color"},            .{"luminosity"},
});

global_alpha: f64 = 1,
composite_operation: []const u8 = "source-over",
stroke_style: color.RGBA = color.RGBA.Named.black,
stroke_pattern: ?CanvasPattern.Ref = null,
line_width: f64 = 1,
line_cap: LineCap = .butt,
line_join: LineJoin = .miter,
miter_limit: f64 = 10,
shadow_blur: f64 = 0,
/// Null is the initial transparent black.
shadow_color: ?color.RGBA = null,
text_align: TextAlign = .start,
text_baseline: TextBaseline = .alphabetic,

fn positive(value: f64) bool {
    return std.math.isFinite(value) and value > 0;
}

fn serialize(value: color.RGBA, exec: *const Execution) ![]const u8 {
    var writer = std.Io.Writer.Allocating.init(exec.call_arena);
    try value.format(&writer.writer);
    return writer.written();
}

/// Accessors for a context `T` holding a `_state: DrawingState` field.
pub fn Accessors(comptime T: type) type {
    return struct {
        pub fn getGlobalAlpha(self: *const T) f64 {
            return self._state.global_alpha;
        }
        pub fn setGlobalAlpha(self: *T, value: f64) void {
            if (value >= 0 and value <= 1) self._state.global_alpha = value;
        }
        pub fn getGlobalCompositeOperation(self: *const T) []const u8 {
            return self._state.composite_operation;
        }
        pub fn setGlobalCompositeOperation(self: *T, value: []const u8) void {
            const index = composite_operations.getIndex(value) orelse return;
            self._state.composite_operation = composite_operations.keys()[index];
        }
        pub fn getStrokeStyle(self: *const T, exec: *const Execution) !CanvasPattern.Style {
            if (self._state.stroke_pattern) |ref| return .{ .pattern = ref.pattern };
            return .{ .color = try serialize(self._state.stroke_style, exec) };
        }
        pub fn setStrokeStyle(self: *T, value: js.Value) !void {
            if (value.isString() != null) {
                self._state.stroke_style = color.RGBA.parse(try value.toStringSlice()) catch return;
                CanvasPattern.clear(&self._state.stroke_pattern);
                return;
            }
            if (try CanvasPattern.assign(&self._state.stroke_pattern, value)) return;
            const gradient = value.toZig(*CanvasGradient) catch return;
            if (gradient.firstColor()) |c| self._state.stroke_style = c;
            CanvasPattern.clear(&self._state.stroke_pattern);
        }
        pub fn getLineWidth(self: *const T) f64 {
            return self._state.line_width;
        }
        pub fn setLineWidth(self: *T, value: f64) void {
            if (positive(value)) self._state.line_width = value;
        }
        pub fn getLineCap(self: *const T) []const u8 {
            return @tagName(self._state.line_cap);
        }
        pub fn setLineCap(self: *T, value: []const u8) void {
            self._state.line_cap = std.meta.stringToEnum(LineCap, value) orelse return;
        }
        pub fn getLineJoin(self: *const T) []const u8 {
            return @tagName(self._state.line_join);
        }
        pub fn setLineJoin(self: *T, value: []const u8) void {
            self._state.line_join = std.meta.stringToEnum(LineJoin, value) orelse return;
        }
        pub fn getMiterLimit(self: *const T) f64 {
            return self._state.miter_limit;
        }
        pub fn setMiterLimit(self: *T, value: f64) void {
            if (positive(value)) self._state.miter_limit = value;
        }
        pub fn getShadowBlur(self: *const T) f64 {
            return self._state.shadow_blur;
        }
        pub fn setShadowBlur(self: *T, value: f64) void {
            if (std.math.isFinite(value) and value >= 0) self._state.shadow_blur = value;
        }
        pub fn getShadowColor(self: *const T, exec: *const Execution) ![]const u8 {
            const value = self._state.shadow_color orelse return "rgba(0, 0, 0, 0)";
            return serialize(value, exec);
        }
        pub fn setShadowColor(self: *T, value: []const u8) void {
            self._state.shadow_color = color.RGBA.parse(value) catch return;
        }
        pub fn getTextAlign(self: *const T) []const u8 {
            return @tagName(self._state.text_align);
        }
        pub fn setTextAlign(self: *T, value: []const u8) void {
            self._state.text_align = std.meta.stringToEnum(TextAlign, value) orelse return;
        }
        pub fn getTextBaseline(self: *const T) []const u8 {
            return @tagName(self._state.text_baseline);
        }
        pub fn setTextBaseline(self: *T, value: []const u8) void {
            self._state.text_baseline = std.meta.stringToEnum(TextBaseline, value) orelse return;
        }
    };
}
