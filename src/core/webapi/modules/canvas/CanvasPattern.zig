//! https://html.spec.whatwg.org/multipage/canvas.html#canvaspattern
//!
//! A pattern keeps a snapshot of its source pixels. Sources whose pixels Koko
//! never decodes (images, OffscreenCanvas) give a pattern that paints nothing.
//! Sampling is nearest-neighbour. Only fills are painted: strokes are not
//! rasterized, so a stroke pattern is only read back.

const std = @import("std");
const RC = @import("../../../../support/rc.zig").RC;
const js = @import("../../../js/js.zig");
const color = @import("../../../browser/color.zig");
const Page = @import("../../../browser/Page.zig");
const Element = @import("../dom/Element.zig");
const Canvas = @import("../element/html/Canvas.zig");
const Matrix = @import("../dom/DOMMatrixReadOnly.zig");
const ImageBitmap = @import("ImageBitmap.zig");
const ImageData = @import("ImageData.zig");
const Blob = @import("../fileapi/Blob.zig");
const PixelBuffer = @import("PixelBuffer.zig").PixelBuffer;

const CanvasPattern = @This();

pub const Repetition = enum { repeat, @"repeat-x", @"repeat-y", @"no-repeat" };

/// What `fillStyle` and `strokeStyle` read back.
pub const Style = union(enum) {
    color: []const u8,
    pattern: *CanvasPattern,
};

/// A pattern assigned as a context style. The handle keeps the script object,
/// and so the pattern, alive for as long as it is the style.
pub const Ref = struct {
    pattern: *CanvasPattern,
    handle: js.Value.Temp,
};

_rc: RC(u8) = .{},
_arena: std.mem.Allocator,
_repetition: Repetition,
_width: u32,
_height: u32,
/// RGBA rows; empty when the source has no pixels.
_pixels: []const u8,
/// Pattern-to-canvas transform: a, b, c, d, e, f.
_transform: [6]f64 = .{ 1, 0, 0, 1, 0, 0 },

pub fn deinit(self: *CanvasPattern, page: *Page) void {
    page.releaseArena(self._arena);
}

pub fn releaseRef(self: *CanvasPattern, page: *Page) void {
    self._rc.release(self, page);
}

pub fn acquireRef(self: *CanvasPattern) void {
    self._rc.acquire();
}

fn parseRepetition(value: ?[]const u8) !Repetition {
    const text = value orelse return .repeat;
    if (text.len == 0) return .repeat;
    return std.meta.stringToEnum(Repetition, text) orelse error.SyntaxError;
}

/// createPattern(image, repetition). Null means the image is not available yet.
pub fn create(source: js.Value, repetition_: ?[]const u8, exec: *const js.Execution) !?*CanvasPattern {
    if (!source.isObject()) return error.TypeError;
    // ImageData and Blob are ImageBitmap sources, not canvas image sources.
    if (source.toZig(*ImageData)) |_| return error.TypeError else |_| {}
    if (source.toZig(*Blob)) |_| return error.TypeError else |_| {}
    if (source.toZig(*ImageBitmap)) |bitmap| {
        if (bitmap._closed) return error.InvalidStateError;
    } else |_| {}
    if (source.toZig(*Element)) |element| {
        if (element.is(Canvas)) |canvas| {
            if (canvas.getWidth() == 0 or canvas.getHeight() == 0) return error.InvalidStateError;
        }
    } else |_| {}

    const repetition = try parseRepetition(repetition_);
    const image = (try ImageBitmap.readSource(source, source.local)) orelse return null;

    const arena = try exec.getArena(.large, "CanvasPattern");
    errdefer exec.releaseArena(arena);
    const pixels: []const u8 = if (image.pixels) |found| try arena.dupe(u8, found) else &.{};
    return try exec._factory.create(CanvasPattern{
        ._arena = arena,
        ._repetition = repetition,
        ._width = image.width,
        ._height = image.height,
        ._pixels = pixels,
    });
}

/// Non-finite members leave the transform unchanged.
pub fn setTransform(self: *CanvasPattern, init_: ?Matrix.DOMMatrixInit) !void {
    const m = (try Matrix.fixupDict(init_ orelse .{})).m;
    const next = [6]f64{ m[0], m[1], m[4], m[5], m[12], m[13] };
    for (next) |value| if (!std.math.isFinite(value)) return;
    self._transform = next;
}

/// Makes `value` the pattern style in `slot` if it is a CanvasPattern.
pub fn assign(slot: *?Ref, value: js.Value) !bool {
    const pattern = value.toZig(*CanvasPattern) catch return false;
    const handle = try value.temp();
    clear(slot);
    slot.* = .{ .pattern = pattern, .handle = handle };
    return true;
}

pub fn clear(slot: *?Ref) void {
    if (slot.*) |ref| ref.handle.release();
    slot.* = null;
}

fn wrap(position: f64, size: u32, repeats: bool) ?usize {
    const extent: f64 = @floatFromInt(size);
    if (!std.math.isFinite(position)) return null;
    if (!repeats and (position < 0 or position >= extent)) return null;
    const wrapped = @mod(position, extent);
    return @min(@as(usize, @intFromFloat(wrapped)), size - 1);
}

/// The pattern colour at a canvas position.
pub fn colorAt(self: *const CanvasPattern, x: f64, y: f64) color.RGBA {
    const transparent = color.RGBA.Named.transparent;
    if (self._pixels.len == 0) return transparent;
    const a, const b, const c, const d, const e, const f = self._transform;
    const determinant = a * d - b * c;
    if (determinant == 0) return transparent;

    const dx = x - e;
    const dy = y - f;
    const repeats_x = self._repetition == .repeat or self._repetition == .@"repeat-x";
    const repeats_y = self._repetition == .repeat or self._repetition == .@"repeat-y";
    const column = wrap((d * dx - c * dy) / determinant, self._width, repeats_x) orelse return transparent;
    const row = wrap((a * dy - b * dx) / determinant, self._height, repeats_y) orelse return transparent;

    const offset = (row * self._width + column) * 4;
    return .{
        .r = self._pixels[offset],
        .g = self._pixels[offset + 1],
        .b = self._pixels[offset + 2],
        .a = self._pixels[offset + 3],
    };
}

fn blend(self: *const CanvasPattern, buffer: *PixelBuffer, x: usize, y: usize, opacity: f64) void {
    const px: f64 = @floatFromInt(x);
    const py: f64 = @floatFromInt(y);
    var rgba = self.colorAt(px + 0.5, py + 0.5);
    rgba.a = @intFromFloat(@round(@as(f64, @floatFromInt(rgba.a)) * opacity));
    if (rgba.a != 0) buffer.fillRect(px, py, 1, 1, rgba);
}

pub fn fillRect(self: *const CanvasPattern, buffer: *PixelBuffer, x: f64, y: f64, w: f64, h: f64, alpha: f64) void {
    for ([_]f64{ x, y, w, h }) |value| if (!std.math.isFinite(value)) return;
    const max_x: f64 = @floatFromInt(buffer.width);
    const max_y: f64 = @floatFromInt(buffer.height);
    const left: usize = @intFromFloat(@floor(std.math.clamp(@min(x, x + w), 0, max_x)));
    const right: usize = @intFromFloat(@floor(std.math.clamp(@max(x, x + w), 0, max_x)));
    const top: usize = @intFromFloat(@floor(std.math.clamp(@min(y, y + h), 0, max_y)));
    const bottom: usize = @intFromFloat(@floor(std.math.clamp(@max(y, y + h), 0, max_y)));
    for (top..bottom) |row| {
        for (left..right) |column| self.blend(buffer, column, row, alpha);
    }
}

/// Paints the pattern wherever `mask`, a same-sized buffer, has coverage.
pub fn fillMask(self: *const CanvasPattern, buffer: *PixelBuffer, mask: *const PixelBuffer, alpha: f64) void {
    for (0..buffer.height) |row| {
        for (0..buffer.width) |column| {
            const coverage = mask.pixels[(row * mask.width + column) * 4 + 3];
            if (coverage == 0) continue;
            self.blend(buffer, column, row, alpha * @as(f64, @floatFromInt(coverage)) / 255.0);
        }
    }
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(CanvasPattern);

    pub const Meta = struct {
        pub const name = "CanvasPattern";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const setTransform = bridge.function(CanvasPattern.setTransform, .{ .dom_exception = true });
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: CanvasPattern" {
    try testing.htmlRunner("regression/canvas_pattern.html", .{});
}
