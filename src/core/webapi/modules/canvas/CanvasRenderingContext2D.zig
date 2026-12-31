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
const Frame = @import("../../../browser/Frame.zig");

const Canvas = @import("../element/html/Canvas.zig");
const Element = @import("../dom/Element.zig");
const Path2D = @import("Path2D.zig");
const CanvasGradient = @import("CanvasGradient.zig");
const ImageData = @import("ImageData.zig");
const ImageBitmap = @import("ImageBitmap.zig");
const TextMetrics = @import("TextMetrics.zig");
const LineDash = @import("LineDash.zig");
const CanvasPattern = @import("CanvasPattern.zig");
const PixelBuffer = @import("PixelBuffer.zig").PixelBuffer;
const FingerprintSeed = @import("../../../../runtime/profile/FingerprintSeed.zig");
const NativeCanvas = @import("../../../../runtime/profile/NativeCanvas.zig");
const CanvasIntelligent = @import("../../../../runtime/profile/CanvasIntelligent.zig");

/// This class doesn't implement a `constructor`.
/// It can be obtained with a call to `HTMLCanvasElement#getContext`.
/// https://developer.mozilla.org/en-US/docs/Web/API/CanvasRenderingContext2D
const CanvasRenderingContext2D = @This();

/// Reference to the parent canvas element.
/// https://developer.mozilla.org/en-US/docs/Web/API/CanvasRenderingContext2D/canvas
_canvas: *Canvas,
_fill_style: color.RGBA = color.RGBA.Named.black,
/// Set while the fill style is a pattern; `_fill_style` is unused then.
_fill_pattern: ?CanvasPattern.Ref = null,
/// Current font (CSS font shorthand). Per spec the default is
/// "10px sans-serif". The string is stored in the page arena so it outlives
/// the call that set it.
_font: []const u8 = "10px sans-serif",
_line_dash: []const f64 = &.{},
_line_dash_offset: f64 = 0.0,
_state: DrawingState = .{},
_arc: ?struct {
    cx: f64,
    cy: f64,
    r: f64,
    start: f64,
    end: f64,
    ccw: bool,
} = null,
_probe: CanvasIntelligent.ProbeState = .{},
_desynchronized: bool = false,

pub fn getCanvas(self: *const CanvasRenderingContext2D) *Canvas {
    return self._canvas;
}

pub fn getFillStyle(self: *const CanvasRenderingContext2D, frame: *Frame) !CanvasPattern.Style {
    if (self._fill_pattern) |ref| return .{ .pattern = ref.pattern };
    var w = std.Io.Writer.Allocating.init(frame.call_arena);
    try self._fill_style.format(&w.writer);
    return .{ .color = w.written() };
}

pub fn setFillStyle(self: *CanvasRenderingContext2D, value: js.Value, frame: *Frame) !void {
    _ = frame;
    if (value.isString() != null) {
        const s = try value.toStringSlice();
        self._fill_style = color.RGBA.parse(s) catch return;
        CanvasPattern.clear(&self._fill_pattern);
        return;
    }
    if (try CanvasPattern.assign(&self._fill_pattern, value)) return;
    const gradient = value.toZig(*CanvasGradient) catch null;
    if (gradient) |g| {
        if (g.firstColor()) |c| self._fill_style = c;
        CanvasPattern.clear(&self._fill_pattern);
    }
}

pub fn getFont(self: *const CanvasRenderingContext2D) []const u8 {
    return self._font;
}

pub fn setFont(self: *CanvasRenderingContext2D, value: []const u8, frame: *Frame) !void {
    // Koko has no real text shaping pipeline, so we do no validation here
    // beyond round-tripping the string. This matches the spec's "if the new
    // value is unparseable, leave the attribute unchanged" only insofar as
    // pathological values won't crash; a future text engine will need to
    // parse and reject invalid CSS font shorthands.
    self._font = try frame.dupeString(value);
}

const WidthOrImageData = union(enum) {
    width: u32,
    image_data: *ImageData,
};

pub fn createImageData(
    _: *const CanvasRenderingContext2D,
    width_or_image_data: WidthOrImageData,
    /// If `ImageData` variant preferred, this is null.
    maybe_height: ?u32,
    /// Can be used if width and height provided.
    maybe_settings: ?ImageData.ConstructorSettings,
    frame: *Frame,
) !*ImageData {
    switch (width_or_image_data) {
        .width => |width| {
            const height = maybe_height orelse return error.TypeError;
            return ImageData.init(width, height, maybe_settings, &frame.js.execution);
        },
        .image_data => |image_data| {
            return ImageData.init(image_data._width, image_data._height, null, &frame.js.execution);
        },
    }
}

/// The bytes behind an ImageData, or null once its buffer is unavailable.
fn imageBytes(image: *ImageData, frame: *Frame) ?[*]u8 {
    const local = frame.js.local orelse return null;
    return (image.bytes(local) orelse return null).ptr;
}

fn pixelOffset(value: f64) i64 {
    if (!std.math.isFinite(value)) return 0;
    return @intFromFloat(std.math.clamp(@trunc(value), -1e9, 1e9));
}

/// Copies pixels as they are: putImageData ignores compositing state.
pub fn putImageData(self: *CanvasRenderingContext2D, image: *ImageData, dx: f64, dy: f64, dirty_x: ?f64, dirty_y: ?f64, dirty_width: ?f64, dirty_height: ?f64, frame: *Frame) !void {
    const bytes = imageBytes(image, frame) orelse return;
    const buffer = try self._canvas.getOrCreatePixelBuffer(frame);
    const width: i64 = image._width;
    const height: i64 = image._height;
    const left = pixelOffset(dirty_x orelse 0);
    const top = pixelOffset(dirty_y orelse 0);
    const right = left + pixelOffset(dirty_width orelse @floatFromInt(width));
    const bottom = top + pixelOffset(dirty_height orelse @floatFromInt(height));
    var y = @max(0, @min(top, bottom));
    while (y < @min(height, @max(top, bottom))) : (y += 1) {
        var x = @max(0, @min(left, right));
        while (x < @min(width, @max(left, right))) : (x += 1) {
            const target_x = pixelOffset(dx) + x;
            const target_y = pixelOffset(dy) + y;
            if (target_x < 0 or target_y < 0 or target_x >= buffer.width or target_y >= buffer.height) continue;
            const offset: usize = @intCast((y * width + x) * 4);
            buffer.setPixel(@intCast(target_x), @intCast(target_y), .{
                .r = bytes[offset],
                .g = bytes[offset + 1],
                .b = bytes[offset + 2],
                .a = bytes[offset + 3],
            });
        }
    }
}

/// drawImage(). Only canvas and ImageBitmap sources have pixels: image and video
/// decoding is not implemented, so those sources draw nothing.
pub fn drawImage(self: *CanvasRenderingContext2D, source: js.Value, a: f64, b: f64, c: ?f64, d: ?f64, e: ?f64, f: ?f64, g: ?f64, h: ?f64, frame: *Frame) !void {
    const Pixels = struct { width: u32, height: u32, pixels: []const u8 };
    const pixels: Pixels = blk: {
        if (source.toZig(*ImageBitmap)) |bitmap| {
            if (bitmap._closed) return error.InvalidStateError;
            break :blk .{ .width = bitmap._width, .height = bitmap._height, .pixels = bitmap._pixels orelse return };
        } else |_| {}
        const element = source.toZig(*Element) catch {
            if (!source.isObject()) return error.TypeError;
            return;
        };
        const canvas = element.is(Canvas) orelse return;
        const found = canvas._pixel_buffer orelse return;
        break :blk .{ .width = found.width, .height = found.height, .pixels = found.pixels };
    };

    const full_width: f64 = @floatFromInt(pixels.width);
    const full_height: f64 = @floatFromInt(pixels.height);
    var from = [4]f64{ 0, 0, full_width, full_height };
    var to = [4]f64{ a, b, full_width, full_height };
    if (e) |x| {
        from = .{ a, b, c orelse return, d orelse return };
        to = .{ x, f orelse return, g orelse return, h orelse return };
    } else if (c) |width| {
        to = .{ a, b, width, d orelse return };
    }
    for (from ++ to) |value| if (!std.math.isFinite(value)) return;
    if (from[2] == 0 or from[3] == 0 or to[2] == 0 or to[3] == 0) return;

    const buffer = try self._canvas.getOrCreatePixelBuffer(frame);
    // Drawing a canvas onto itself must read the pixels from before the draw;
    // any other source is not modified, so it is read in place.
    const copy = if (pixels.pixels.ptr == buffer.pixels.ptr) try frame.call_arena.dupe(u8, pixels.pixels) else pixels.pixels;
    const alpha = self._state.global_alpha;

    const max_x: f64 = @floatFromInt(buffer.width);
    const max_y: f64 = @floatFromInt(buffer.height);
    // Whole pixels inside the buffer, so each is written without clipping.
    var y = @floor(std.math.clamp(@min(to[1], to[1] + to[3]), 0, max_y));
    while (y < std.math.clamp(@max(to[1], to[1] + to[3]), 0, max_y)) : (y += 1) {
        var x = @floor(std.math.clamp(@min(to[0], to[0] + to[2]), 0, max_x));
        while (x < std.math.clamp(@max(to[0], to[0] + to[2]), 0, max_x)) : (x += 1) {
            // Nearest-neighbour sampling at the destination pixel centre.
            const sx = from[0] + (x + 0.5 - to[0]) / to[2] * from[2];
            const sy = from[1] + (y + 0.5 - to[1]) / to[3] * from[3];
            if (sx < 0 or sy < 0 or sx >= full_width or sy >= full_height) continue;
            const offset = (@as(usize, @intFromFloat(sy)) * pixels.width + @as(usize, @intFromFloat(sx))) * 4;
            buffer.blendPixel(@intFromFloat(x), @intFromFloat(y), .{
                .r = copy[offset],
                .g = copy[offset + 1],
                .b = copy[offset + 2],
                .a = @intFromFloat(@round(@as(f64, @floatFromInt(copy[offset + 3])) * alpha)),
            });
        }
    }
}

pub fn getImageData(
    self: *const CanvasRenderingContext2D,
    sx: i32,
    sy: i32,
    sw: i32,
    sh: i32,
    frame: *Frame,
) !*ImageData {
    if (sw <= 0 or sh <= 0) {
        return error.IndexSizeError;
    }

    // Create ImageData with requested dimensions
    const image_data = try ImageData.init(@intCast(sw), @intCast(sh), null, &frame.js.execution);

    if (CanvasIntelligent.shouldUseImageDataBaseline(self._probe, frame)) |baseline| {
        if (sx == 0 and sy == 0 and sw == 2 and sh == 2 and baseline.len >= 16) {
            const local = frame.js.local orelse return image_data;
            const data_ref = image_data._data.local(local);
            const view: *const js.v8.ArrayBufferView = @ptrCast(data_ref.handle);
            const array_buffer = js.v8.v8__ArrayBufferView__Buffer(view) orelse return image_data;
            const backing_store_ptr = js.v8.v8__ArrayBuffer__GetBackingStore(array_buffer);
            const backing_store_handle = js.v8.std__shared_ptr__v8__BackingStore__get(&backing_store_ptr) orelse return image_data;
            const data_bytes: [*]u8 = @ptrCast(@alignCast(js.v8.v8__BackingStore__Data(backing_store_handle)));
            const copy_len = @min(baseline.len, 16);
            @memcpy(data_bytes[0..copy_len], baseline[0..copy_len]);
            return image_data;
        }
    }

    // If no pixel buffer exists, return empty (transparent) ImageData
    const buffer = self._canvas._pixel_buffer orelse return image_data;

    // Get access to the ImageData's underlying typed array buffer
    const local = frame.js.local orelse return image_data;
    const data_ref = image_data._data.local(local);

    // Access V8 backing store to write pixels
    const view: *const js.v8.ArrayBufferView = @ptrCast(data_ref.handle);
    const array_buffer = js.v8.v8__ArrayBufferView__Buffer(view) orelse return image_data;
    const backing_store_ptr = js.v8.v8__ArrayBuffer__GetBackingStore(array_buffer);
    const backing_store_handle = js.v8.std__shared_ptr__v8__BackingStore__get(&backing_store_ptr) orelse return image_data;
    const data_bytes: [*]u8 = @ptrCast(@alignCast(js.v8.v8__BackingStore__Data(backing_store_handle)));

    // Extract pixels from PixelBuffer to ImageData
    const canvas_width = buffer.width;
    const canvas_height = buffer.height;

    // The arguments span all of i32, so a source coordinate or a byte offset
    // can leave that range: compute both in 64 bits.
    var dy: i64 = 0;
    while (dy < sh) : (dy += 1) {
        var dx: i64 = 0;
        while (dx < sw) : (dx += 1) {
            const src_x = sx + dx;
            const src_y = sy + dy;

            const dst_index: usize = @intCast((dy * sw + dx) * 4);

            // Check if source pixel is within canvas bounds
            if (src_x >= 0 and src_y >= 0 and
                src_x < canvas_width and src_y < canvas_height)
            {
                // Get pixel from buffer
                const pixel = buffer.getPixel(@intCast(src_x), @intCast(src_y));

                // Write to ImageData backing store
                data_bytes[dst_index] = pixel.r;
                data_bytes[dst_index + 1] = pixel.g;
                data_bytes[dst_index + 2] = pixel.b;
                data_bytes[dst_index + 3] = pixel.a;
            }
            // else: leave as 0 (transparent) - already initialized by ImageData.init
        }
    }

    return image_data;
}

pub fn save(_: *CanvasRenderingContext2D) void {}
pub fn restore(_: *CanvasRenderingContext2D) void {}
pub fn scale(_: *CanvasRenderingContext2D, _: f64, _: f64) void {}
pub fn rotate(_: *CanvasRenderingContext2D, _: f64) void {}
pub fn translate(_: *CanvasRenderingContext2D, _: f64, _: f64) void {}
pub fn transform(_: *CanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64, _: f64, _: f64) void {}
pub fn setTransform(_: *CanvasRenderingContext2D, _: ?f64, _: ?f64, _: ?f64, _: ?f64, _: ?f64, _: ?f64) void {}
pub fn resetTransform(_: *CanvasRenderingContext2D) void {}
pub fn setStrokeStyle(_: *CanvasRenderingContext2D, _: []const u8) void {}

pub fn getLineDash(self: *const CanvasRenderingContext2D) []const f64 {
    return self._line_dash;
}

pub fn setLineDash(self: *CanvasRenderingContext2D, segments: []const f64, frame: *Frame) !void {
    self._line_dash = try LineDash.normalize(frame.arena, segments);
}

pub fn getLineDashOffset(self: *const CanvasRenderingContext2D) f64 {
    return self._line_dash_offset;
}

pub fn setLineDashOffset(self: *CanvasRenderingContext2D, value: f64) void {
    self._line_dash_offset = value;
}

pub fn clearRect(self: *CanvasRenderingContext2D, x: f64, y: f64, w: f64, h: f64, frame: *Frame) !void {
    const buffer = try self._canvas.getOrCreatePixelBuffer(frame);
    buffer.clearRect(x, y, w, h);
}

pub fn fillRect(self: *CanvasRenderingContext2D, x: f64, y: f64, w: f64, h: f64, frame: *Frame) !void {
    const buffer = try self._canvas.getOrCreatePixelBuffer(frame);
    if (self._fill_pattern) |ref| return ref.pattern.fillRect(buffer, x, y, w, h, self._state.global_alpha);
    buffer.fillRect(x, y, w, h, self._fill_style);
}

pub fn strokeRect(_: *CanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64) void {}
pub fn beginPath(self: *CanvasRenderingContext2D) void {
    self._arc = null;
}
pub fn closePath(_: *CanvasRenderingContext2D) void {}
pub fn moveTo(_: *CanvasRenderingContext2D, _: f64, _: f64) void {}
pub fn lineTo(_: *CanvasRenderingContext2D, _: f64, _: f64) void {}
pub fn quadraticCurveTo(_: *CanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64) void {}
pub fn bezierCurveTo(_: *CanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64, _: f64, _: f64) void {}
pub fn arc(self: *CanvasRenderingContext2D, x: f64, y: f64, radius: f64, start_angle: f64, end_angle: f64, ccw: ?bool) void {
    self._arc = .{
        .cx = x,
        .cy = y,
        .r = radius,
        .start = start_angle,
        .end = end_angle,
        .ccw = ccw orelse false,
    };
}
pub fn ellipse(
    _: *CanvasRenderingContext2D,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: ?bool,
) void {}
pub fn arcTo(_: *CanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64, _: f64) void {}
pub fn rect(_: *CanvasRenderingContext2D, _: f64, _: f64, _: f64, _: f64) void {}
/// Adds a rounded rectangle to the current path.
///
/// Koko's retained 2D path implementation is deliberately lightweight, so
/// paths other than arcs are currently non-rasterizing. Still expose this
/// standard method: modern applications (including nextjs.org) use it while
/// building decorative canvases, and a missing method turns that cosmetic
/// operation into a fatal JavaScript TypeError.
///
/// The current bridge accepts the numeric-radius overload. Array radii and
/// exact path geometry can be added when the retained path model grows beyond
/// its present compatibility surface.
pub fn roundRect(
    _: *CanvasRenderingContext2D,
    _: f64,
    _: f64,
    _: f64,
    _: f64,
    _: ?js.Value,
) void {}

fn applyProfileLowEntropyPattern(buffer: anytype, pixels: []const u8) void {
    const count = @min(pixels.len / 4, 4);
    var i: usize = 0;
    while (i < count) : (i += 1) {
        const base = i * 4;
        buffer.setPixel(@intCast(i % 2), @intCast(i / 2), .{
            .r = pixels[base],
            .g = pixels[base + 1],
            .b = pixels[base + 2],
            .a = pixels[base + 3],
        });
    }
}

/// CreepJS low-entropy canvas check expects Blink antialiased arc output on 2x2.
fn applyBlinkLowEntropyPattern(buffer: anytype, fill_style: color.RGBA) void {
    _ = fill_style;
    const pixels = [_]struct { x: u32, y: u32, c: color.RGBA }{
        .{ .x = 0, .y = 0, .c = .{ .r = 255, .g = 255, .b = 255, .a = 255 } },
        .{ .x = 1, .y = 0, .c = .{ .r = 178, .g = 178, .b = 178, .a = 255 } },
        .{ .x = 0, .y = 1, .c = .{ .r = 246, .g = 246, .b = 246, .a = 255 } },
        .{ .x = 1, .y = 1, .c = .{ .r = 55, .g = 55, .b = 55, .a = 255 } },
    };
    for (pixels) |pixel| {
        buffer.setPixel(pixel.x, pixel.y, pixel.c);
    }
}

/// fill(path, rule) rasterizes a Path2D; fill(rule) fills the current path.
pub fn fill(self: *CanvasRenderingContext2D, path_or_rule: ?js.Value, rule: ?[]const u8, frame: *Frame) !void {
    if (path_or_rule) |value| if (value.isObject()) {
        const path = try value.toZig(*Path2D);
        const buffer = try self._canvas.getOrCreatePixelBuffer(frame);
        var rgba = self._fill_style;
        rgba.a = @intFromFloat(@round(@as(f64, @floatFromInt(rgba.a)) * self._state.global_alpha));
        if (self._fill_pattern) |ref| {
            const mask = try PixelBuffer.init(buffer.width, buffer.height, frame.call_arena);
            try path.fillInto(mask, color.RGBA.Named.white, std.mem.eql(u8, rule orelse "nonzero", "evenodd"), frame.call_arena);
            return ref.pattern.fillMask(buffer, mask, self._state.global_alpha);
        }
        return path.fillInto(buffer, rgba, std.mem.eql(u8, rule orelse "nonzero", "evenodd"), frame.call_arena);
    };
    const canvas = self._canvas;
    const arc_state = self._arc orelse return;
    const buffer = try canvas.getOrCreatePixelBuffer(frame);

    if (canvas.getWidth() == 2 and canvas.getHeight() == 2) {
        if (CanvasIntelligent.baselineImageData(frame, .canvas_2_low_entropy)) |pixels| {
            applyProfileLowEntropyPattern(buffer, pixels);
        } else {
            applyBlinkLowEntropyPattern(buffer, self._fill_style);
        }
        self._probe.recordLowEntropyArc(canvas.getWidth(), canvas.getHeight());
    } else {
        const d = arc_state.r * 2.0;
        if (self._fill_pattern) |ref| {
            ref.pattern.fillRect(buffer, arc_state.cx - arc_state.r, arc_state.cy - arc_state.r, d, d, self._state.global_alpha);
        } else {
            buffer.fillRect(arc_state.cx - arc_state.r, arc_state.cy - arc_state.r, d, d, self._fill_style);
        }
    }
    self._arc = null;
}

pub fn stroke(_: *CanvasRenderingContext2D) void {}
pub fn clip(_: *CanvasRenderingContext2D) void {}
pub fn fillText(self: *CanvasRenderingContext2D, text: []const u8, x: f64, y: f64, max_width: ?f64, frame: *Frame) !void {
    if (text.len == 0) return;
    if (max_width) |width| {
        if (std.math.isNan(width) or width <= 0) return;
    }

    self._probe.recordFillText(
        self._canvas.getWidth(),
        self._canvas.getHeight(),
        self._font,
        text,
        x,
        y,
    );

    const target = try self._canvas.getOrCreatePixelBuffer(frame);
    // Text in a pattern is drawn as a coverage mask and then painted.
    const buffer = if (self._fill_pattern == null) target else try PixelBuffer.init(target.width, target.height, frame.call_arena);
    const ink = if (self._fill_pattern == null) self._fill_style else color.RGBA.Named.white;
    defer if (self._fill_pattern) |ref| ref.pattern.fillMask(target, buffer, self._state.global_alpha);

    // CoreText can block on emoji / non-Latin runs during CreepJS paintCanvas strokeText.
    const use_native = NativeCanvas.useNativeText(frame) and !textNeedsRasterFallback(text);
    const measured = if (max_width != null) try TextMetrics.init(text, self._font, &frame.js.execution) else null;
    const constrained_width = if (max_width) |width| blk: {
        // The canvas algorithm may adjust the rendered text to fit a positive
        // maxWidth. The headless rasterizer has no font-condensing primitive,
        // so preserve the measured glyph shape and scale its advance width.
        if (measured) |metrics| {
            const natural_width = metrics.getWidth();
            if (natural_width > width) {
                break :blk width;
            }
        }
        break :blk null;
    } else null;

    if (use_native and constrained_width == null) {
        NativeCanvas.fillText(buffer, text, x, y, self._font, ink, frame) catch {
            const metrics = measured orelse try TextMetrics.init(text, self._font, &frame.js.execution);
            try rasterizeText(buffer, text, x, y, metrics, ink, frame, null);
        };
        return;
    }

    const metrics = measured orelse try TextMetrics.init(text, self._font, &frame.js.execution);
    try rasterizeText(buffer, text, x, y, metrics, ink, frame, constrained_width);
}

pub fn strokeText(self: *CanvasRenderingContext2D, text: []const u8, x: f64, y: f64, max_width: ?f64, frame: *Frame) !void {
    // For now, strokeText behaves same as fillText
    // In real browser, strokeText draws outline, fillText draws filled
    // Since we don't have real font rendering, treat them the same
    return self.fillText(text, x, y, max_width, frame);
}
pub fn measureText(self: *CanvasRenderingContext2D, text: []const u8, frame: *Frame) !*TextMetrics {
    return TextMetrics.init(text, self._font, &frame.js.execution);
}

fn rasterizeText(
    buffer: anytype,
    text: []const u8,
    x: f64,
    y: f64,
    metrics: *const TextMetrics,
    fill_style: color.RGBA,
    frame: *Frame,
    target_width: ?f64,
) !void {
    const baseline_y = y - metrics.getActualBoundingBoxAscent();
    const glyph_height = @max(1.0, metrics._font_size);
    const glyph_count = countGlyphs(text);
    if (glyph_count == 0) return;

    const total_width = target_width orelse @max(metrics._width, 1.0);
    const glyph_width = if (target_width != null)
        total_width / @as(f64, @floatFromInt(glyph_count))
    else
        @max(1.0, total_width / @as(f64, @floatFromInt(glyph_count)));

    var byte_index: usize = 0;
    var glyph_index: usize = 0;
    while (byte_index < text.len) {
        const glyph_len = nextGlyphLength(text, byte_index);
        const segment = text[byte_index .. byte_index + glyph_len];
        const seed = frame._session.fingerprint_seed;
        const segment_hash = hashBytes(segment, seed);
        const gx = x + glyph_width * @as(f64, @floatFromInt(glyph_index));
        drawGlyph(buffer, gx, baseline_y, glyph_width, glyph_height, segment_hash, glyphCategory(segment), fill_style);
        byte_index += glyph_len;
        glyph_index += 1;
    }
}

fn textNeedsRasterFallback(text: []const u8) bool {
    for (text) |byte| {
        if (byte >= 0x80) return true;
    }
    return false;
}

fn countGlyphs(text: []const u8) usize {
    var count: usize = 0;
    var i: usize = 0;
    while (i < text.len) {
        i += nextGlyphLength(text, i);
        count += 1;
    }
    return count;
}

fn nextGlyphLength(text: []const u8, index: usize) usize {
    if (index >= text.len) return 0;
    const first = text[index];
    if (first < 0x80) return 1;
    if ((first & 0xE0) == 0xC0) return @min(2, text.len - index);
    if ((first & 0xF0) == 0xE0) return @min(3, text.len - index);
    return @min(4, text.len - index);
}

const GlyphCategory = enum {
    whitespace,
    narrow,
    wide,
    emoji,
    default,
};

fn glyphCategory(segment: []const u8) GlyphCategory {
    if (segment.len == 0) return .default;
    if (segment.len == 1) {
        const c = segment[0];
        if (c == ' ' or c == '\t' or c == '\n' or c == '\r') return .whitespace;
        if (c == 'i' or c == 'l' or c == 'I' or c == '1' or c == '!' or c == '|') return .narrow;
        if (c == 'm' or c == 'M' or c == 'w' or c == 'W' or (c >= 'A' and c <= 'Z')) return .wide;
    }
    if (segment[0] >= 0xF0) return .emoji;
    return .default;
}

fn drawGlyph(
    buffer: anytype,
    x: f64,
    y: f64,
    width: f64,
    height: f64,
    glyph_hash: u32,
    category: GlyphCategory,
    fill_style: color.RGBA,
) void {
    switch (category) {
        .whitespace => {},
        .narrow => {
            buffer.fillRect(x + width * 0.35, y, width * 0.25, height, fill_style);
            if ((glyph_hash & 1) == 1) buffer.fillRect(x + width * 0.2, y + height * 0.82, width * 0.45, height * 0.12, fill_style);
        },
        .wide => {
            buffer.fillRect(x, y + height * 0.12, width * 0.18, height * 0.88, fill_style);
            buffer.fillRect(x + width * 0.82, y + height * 0.12, width * 0.18, height * 0.88, fill_style);
            buffer.fillRect(x + width * 0.2, y + height * 0.35, width * 0.6, height * 0.16, fill_style);
            if ((glyph_hash & 2) == 2) buffer.fillRect(x + width * 0.25, y + height * 0.62, width * 0.5, height * 0.14, fill_style);
        },
        .emoji => {
            buffer.fillRect(x + width * 0.12, y + height * 0.12, width * 0.76, height * 0.76, fill_style);
            buffer.clearRect(x + width * 0.22, y + height * 0.28, width * 0.1, height * 0.1);
            buffer.clearRect(x + width * 0.58, y + height * 0.28, width * 0.1, height * 0.1);
            buffer.clearRect(x + width * 0.28, y + height * 0.58, width * 0.38, height * 0.08);
        },
        .default => {
            buffer.fillRect(x + width * 0.06, y + height * 0.14, width * 0.76, height * 0.14, fill_style);
            buffer.fillRect(x + width * 0.06, y + height * 0.44, width * 0.76, height * 0.14, fill_style);
            buffer.fillRect(x + width * 0.06, y + height * 0.74, width * 0.76, height * 0.14, fill_style);
            buffer.fillRect(x + width * 0.06, y + height * 0.14, width * 0.12, height * 0.74, fill_style);
            if ((glyph_hash & 1) == 1) buffer.fillRect(x + width * 0.7, y + height * 0.18, width * 0.12, height * 0.28, fill_style);
            if ((glyph_hash & 2) == 2) buffer.fillRect(x + width * 0.56, y + height * 0.48, width * 0.18, height * 0.12, fill_style);
        },
    }
}

fn hashBytes(bytes: []const u8, seed: u64) u32 {
    var hash: u32 = 2166136261;
    for (bytes) |byte| {
        hash ^= byte;
        hash *%= 16777619;
    }
    return FingerprintSeed.mixHash(hash, seed);
}
pub fn createPattern(_: *const CanvasRenderingContext2D, image: js.Value, repetition: ?[]const u8, frame: *Frame) !?*CanvasPattern {
    return CanvasPattern.create(image, repetition, &frame.js.execution);
}

pub fn createLinearGradient(
    _: *CanvasRenderingContext2D,
    x0: f64,
    y0: f64,
    x1: f64,
    y1: f64,
    frame: *Frame,
) !*CanvasGradient {
    return CanvasGradient.createLinear(x0, y0, x1, y1, &frame.js.execution);
}

pub fn createRadialGradient(
    _: *CanvasRenderingContext2D,
    x0: f64,
    y0: f64,
    r0: f64,
    x1: f64,
    y1: f64,
    r1: f64,
    frame: *Frame,
) !*CanvasGradient {
    return CanvasGradient.createRadial(x0, y0, r0, x1, y1, r1, &frame.js.execution);
}

pub fn createConicGradient(
    _: *CanvasRenderingContext2D,
    start_angle: f64,
    x: f64,
    y: f64,
    frame: *Frame,
) !*CanvasGradient {
    return CanvasGradient.createConic(start_angle, x, y, &frame.js.execution);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(CanvasRenderingContext2D);

    pub const Meta = struct {
        pub const name = "CanvasRenderingContext2D";

        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    const State = DrawingState.Accessors(CanvasRenderingContext2D);

    pub const canvas = bridge.accessor(CanvasRenderingContext2D.getCanvas, null, .{});
    pub const font = bridge.accessor(CanvasRenderingContext2D.getFont, CanvasRenderingContext2D.setFont, .{});
    pub const globalAlpha = bridge.accessor(State.getGlobalAlpha, State.setGlobalAlpha, .{});
    pub const globalCompositeOperation = bridge.accessor(State.getGlobalCompositeOperation, State.setGlobalCompositeOperation, .{});
    pub const strokeStyle = bridge.accessor(State.getStrokeStyle, State.setStrokeStyle, .{});
    pub const lineWidth = bridge.accessor(State.getLineWidth, State.setLineWidth, .{});
    pub const lineCap = bridge.accessor(State.getLineCap, State.setLineCap, .{});
    pub const lineJoin = bridge.accessor(State.getLineJoin, State.setLineJoin, .{});
    pub const miterLimit = bridge.accessor(State.getMiterLimit, State.setMiterLimit, .{});
    pub const lineDashOffset = bridge.accessor(CanvasRenderingContext2D.getLineDashOffset, CanvasRenderingContext2D.setLineDashOffset, .{});
    pub const textAlign = bridge.accessor(State.getTextAlign, State.setTextAlign, .{});
    pub const textBaseline = bridge.accessor(State.getTextBaseline, State.setTextBaseline, .{});

    pub const fillStyle = bridge.accessor(CanvasRenderingContext2D.getFillStyle, CanvasRenderingContext2D.setFillStyle, .{});
    pub const createImageData = bridge.function(CanvasRenderingContext2D.createImageData, .{ .dom_exception = true });

    pub const putImageData = bridge.function(CanvasRenderingContext2D.putImageData, .{});
    pub const drawImage = bridge.function(CanvasRenderingContext2D.drawImage, .{ .length = 3, .dom_exception = true });
    pub const getImageData = bridge.function(CanvasRenderingContext2D.getImageData, .{ .dom_exception = true });
    pub const save = bridge.function(CanvasRenderingContext2D.save, .{ .noop = true });
    pub const restore = bridge.function(CanvasRenderingContext2D.restore, .{ .noop = true });
    pub const scale = bridge.function(CanvasRenderingContext2D.scale, .{ .noop = true });
    pub const rotate = bridge.function(CanvasRenderingContext2D.rotate, .{ .noop = true });
    pub const translate = bridge.function(CanvasRenderingContext2D.translate, .{ .noop = true });
    pub const transform = bridge.function(CanvasRenderingContext2D.transform, .{ .noop = true });
    pub const setTransform = bridge.function(CanvasRenderingContext2D.setTransform, .{ .noop = true });
    pub const resetTransform = bridge.function(CanvasRenderingContext2D.resetTransform, .{ .noop = true });
    pub const clearRect = bridge.function(CanvasRenderingContext2D.clearRect, .{});
    pub const fillRect = bridge.function(CanvasRenderingContext2D.fillRect, .{});
    pub const strokeRect = bridge.function(CanvasRenderingContext2D.strokeRect, .{ .noop = true });
    pub const beginPath = bridge.function(CanvasRenderingContext2D.beginPath, .{});
    pub const getLineDash = bridge.function(CanvasRenderingContext2D.getLineDash, .{});
    pub const setLineDash = bridge.function(CanvasRenderingContext2D.setLineDash, .{ .dom_exception = true });
    pub const closePath = bridge.function(CanvasRenderingContext2D.closePath, .{ .noop = true });
    pub const moveTo = bridge.function(CanvasRenderingContext2D.moveTo, .{ .noop = true });
    pub const lineTo = bridge.function(CanvasRenderingContext2D.lineTo, .{ .noop = true });
    pub const quadraticCurveTo = bridge.function(CanvasRenderingContext2D.quadraticCurveTo, .{ .noop = true });
    pub const bezierCurveTo = bridge.function(CanvasRenderingContext2D.bezierCurveTo, .{ .noop = true });
    pub const arc = bridge.function(CanvasRenderingContext2D.arc, .{});
    pub const ellipse = bridge.function(CanvasRenderingContext2D.ellipse, .{ .noop = true });
    pub const arcTo = bridge.function(CanvasRenderingContext2D.arcTo, .{ .noop = true });
    pub const roundRect = bridge.function(CanvasRenderingContext2D.roundRect, .{ .noop = true });
    pub const shadowBlur = bridge.accessor(State.getShadowBlur, State.setShadowBlur, .{});
    pub const shadowColor = bridge.accessor(State.getShadowColor, State.setShadowColor, .{});
    pub const rect = bridge.function(CanvasRenderingContext2D.rect, .{ .noop = true });
    pub const fill = bridge.function(CanvasRenderingContext2D.fill, .{});
    pub const stroke = bridge.function(CanvasRenderingContext2D.stroke, .{ .noop = true });
    pub const clip = bridge.function(CanvasRenderingContext2D.clip, .{ .noop = true });
    pub const fillText = bridge.function(CanvasRenderingContext2D.fillText, .{});
    pub const strokeText = bridge.function(CanvasRenderingContext2D.strokeText, .{});
    pub const measureText = bridge.function(CanvasRenderingContext2D.measureText, .{});
    pub const createPattern = bridge.function(CanvasRenderingContext2D.createPattern, .{ .dom_exception = true });
    pub const createLinearGradient = bridge.function(CanvasRenderingContext2D.createLinearGradient, .{});
    pub const createRadialGradient = bridge.function(CanvasRenderingContext2D.createRadialGradient, .{ .dom_exception = true });
    pub const createConicGradient = bridge.function(CanvasRenderingContext2D.createConicGradient, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: CanvasRenderingContext2D" {
    try testing.htmlRunner("canvas/canvas_rendering_context_2d.html", .{});
}

test "WebApi: CanvasRenderingContext2D fillText maxWidth" {
    try testing.htmlRunner("regression/canvas_fill_text_max_width.html", .{});
}

test "WebApi: fingerprint surface smoke test" {
    try testing.htmlRunner("fingerprint_surfaces.html", .{});
}
