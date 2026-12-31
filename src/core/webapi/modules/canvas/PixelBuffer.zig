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
const color = @import("../../../browser/color.zig");

/// Pixel buffer for canvas rendering.
/// Stores RGBA pixels in row-major order.
pub const PixelBuffer = struct {
    width: u32,
    height: u32,
    pixels: []u8, // RGBA format, 4 bytes per pixel
    allocator: std.mem.Allocator,

    /// Initialize a new pixel buffer with given dimensions.
    pub fn init(width: u32, height: u32, allocator: std.mem.Allocator) !*PixelBuffer {
        const pixel_count = try std.math.mul(usize, width, height);
        const byte_count = try std.math.mul(usize, pixel_count, 4);

        const pixels = try allocator.alloc(u8, byte_count);
        errdefer allocator.free(pixels);
        @memset(pixels, 0);

        const buffer = try allocator.create(PixelBuffer);
        buffer.* = .{
            .width = width,
            .height = height,
            .pixels = pixels,
            .allocator = allocator,
        };

        return buffer;
    }

    /// Free the pixel buffer.
    pub fn deinit(self: *PixelBuffer) void {
        self.allocator.free(self.pixels);
        self.allocator.destroy(self);
    }

    /// Clear the entire buffer with a single color.
    pub fn clear(self: *PixelBuffer, rgba: color.RGBA) void {
        const r = rgba.r;
        const g = rgba.g;
        const b = rgba.b;
        const a = rgba.a;

        var i: usize = 0;
        while (i < self.pixels.len) : (i += 4) {
            self.pixels[i] = r;
            self.pixels[i + 1] = g;
            self.pixels[i + 2] = b;
            self.pixels[i + 3] = a;
        }
    }

    /// Set a single pixel at (x, y).
    pub fn setPixel(self: *PixelBuffer, x: u32, y: u32, rgba: color.RGBA) void {
        if (x >= self.width or y >= self.height) return;

        const index = (@as(usize, y) * self.width + x) * 4;
        self.pixels[index] = rgba.r;
        self.pixels[index + 1] = rgba.g;
        self.pixels[index + 2] = rgba.b;
        self.pixels[index + 3] = rgba.a;
    }

    /// Get a single pixel at (x, y).
    pub fn getPixel(self: *const PixelBuffer, x: u32, y: u32) color.RGBA {
        if (x >= self.width or y >= self.height) {
            return color.RGBA.Named.transparent;
        }

        const index = (@as(usize, y) * self.width + x) * 4;
        return .{
            .r = self.pixels[index],
            .g = self.pixels[index + 1],
            .b = self.pixels[index + 2],
            .a = self.pixels[index + 3],
        };
    }

    const Span = struct { start: u32, end: u32 };

    // Clip in floating point before conversion, including negative extents.
    fn clipSpan(origin: f64, extent: f64, limit: u32) ?Span {
        if (!std.math.isFinite(origin) or !std.math.isFinite(extent) or extent == 0) return null;
        const other = origin + extent;
        const bound: f64 = @floatFromInt(limit);
        const start: u32 = @intFromFloat(@floor(@min(bound, @max(0, @min(origin, other)))));
        const end: u32 = @intFromFloat(@floor(@min(bound, @max(0, @max(origin, other)))));
        if (start >= end) return null;
        return .{ .start = start, .end = end };
    }

    /// Fill a rectangle with a color.
    /// Handles alpha blending if the fill color has alpha < 255.
    pub fn fillRect(self: *PixelBuffer, x: f64, y: f64, w: f64, h: f64, rgba: color.RGBA) void {
        const xs = clipSpan(x, w, self.width) orelse return;
        const ys = clipSpan(y, h, self.height) orelse return;
        const start_x = xs.start;
        const start_y = ys.start;
        const end_x = xs.end;
        const end_y = ys.end;

        // Fast path: opaque fill (no blending needed)
        if (rgba.a == 255) {
            var py: u32 = start_y;
            while (py < end_y) : (py += 1) {
                var px: u32 = start_x;
                while (px < end_x) : (px += 1) {
                    self.setPixel(@intCast(px), @intCast(py), rgba);
                }
            }
            return;
        }

        // Slow path: alpha blending
        var py: u32 = start_y;
        while (py < end_y) : (py += 1) {
            var px: u32 = start_x;
            while (px < end_x) : (px += 1) self.blendPixel(px, py, rgba);
        }
    }

    /// Straight-alpha source-over of one pixel inside the buffer.
    pub fn blendPixel(self: *PixelBuffer, x: u32, y: u32, rgba: color.RGBA) void {
        if (rgba.a == 255) return self.setPixel(x, y, rgba);
        const src_alpha = @as(f32, @floatFromInt(rgba.a)) / 255.0;
        const dst = self.getPixel(x, y);

        // Normalize RGB by output alpha.
        const dst_weight = @as(f32, @floatFromInt(dst.a)) / 255.0 * (1.0 - src_alpha);
        const out_alpha = src_alpha + dst_weight;
        if (out_alpha == 0) return;
        const r = @as(u8, @intFromFloat(@round(@min(255.0, (@as(f32, @floatFromInt(rgba.r)) * src_alpha + @as(f32, @floatFromInt(dst.r)) * dst_weight) / out_alpha))));
        const g = @as(u8, @intFromFloat(@round(@min(255.0, (@as(f32, @floatFromInt(rgba.g)) * src_alpha + @as(f32, @floatFromInt(dst.g)) * dst_weight) / out_alpha))));
        const b = @as(u8, @intFromFloat(@round(@min(255.0, (@as(f32, @floatFromInt(rgba.b)) * src_alpha + @as(f32, @floatFromInt(dst.b)) * dst_weight) / out_alpha))));
        const a = @as(u8, @intFromFloat(@round(@min(255.0, out_alpha * 255.0))));
        self.setPixel(x, y, .{ .r = r, .g = g, .b = b, .a = a });
    }

    /// Clear a rectangle (transparent, no alpha blending).
    pub fn clearRect(self: *PixelBuffer, x: f64, y: f64, w: f64, h: f64) void {
        const xs = clipSpan(x, w, self.width) orelse return;
        const ys = clipSpan(y, h, self.height) orelse return;
        const start_x = xs.start;
        const start_y = ys.start;
        const end_x = xs.end;
        const end_y = ys.end;

        const transparent = color.RGBA.Named.transparent;
        var py: u32 = start_y;
        while (py < end_y) : (py += 1) {
            var px: u32 = start_x;
            while (px < end_x) : (px += 1) {
                self.setPixel(@intCast(px), @intCast(py), transparent);
            }
        }
    }
};

const testing = @import("../../../../testing/testing.zig");

test "PixelBuffer: create and clear" {
    const allocator = testing.allocator;

    const buffer = try PixelBuffer.init(10, 10, allocator);
    defer buffer.deinit();

    try testing.expectEqual(@as(u32, 10), buffer.width);
    try testing.expectEqual(@as(u32, 10), buffer.height);
    try testing.expectEqual(@as(usize, 400), buffer.pixels.len); // 10*10*4

    // Clear to red
    buffer.clear(color.RGBA{ .r = 255, .g = 0, .b = 0, .a = 255 });

    // Check first pixel
    const pixel = buffer.getPixel(0, 0);
    try testing.expectEqual(@as(u8, 255), pixel.r);
    try testing.expectEqual(@as(u8, 0), pixel.g);
    try testing.expectEqual(@as(u8, 0), pixel.b);
    try testing.expectEqual(@as(u8, 255), pixel.a);
}

test "PixelBuffer: setPixel and getPixel" {
    const allocator = testing.allocator;

    const buffer = try PixelBuffer.init(5, 5, allocator);
    defer buffer.deinit();

    buffer.clear(color.RGBA.Named.transparent);

    // Set a blue pixel at (2, 3)
    buffer.setPixel(2, 3, color.RGBA{ .r = 0, .g = 0, .b = 255, .a = 255 });

    const pixel = buffer.getPixel(2, 3);
    try testing.expectEqual(@as(u8, 0), pixel.r);
    try testing.expectEqual(@as(u8, 0), pixel.g);
    try testing.expectEqual(@as(u8, 255), pixel.b);
    try testing.expectEqual(@as(u8, 255), pixel.a);

    // Check out of bounds returns transparent
    const oob = buffer.getPixel(100, 100);
    try testing.expectEqual(@as(u8, 0), oob.a);
}

test "PixelBuffer: fillRect opaque" {
    const allocator = testing.allocator;

    const buffer = try PixelBuffer.init(10, 10, allocator);
    defer buffer.deinit();

    buffer.clear(color.RGBA.Named.white);

    // Fill a 3x3 red rectangle at (2, 2)
    buffer.fillRect(2.0, 2.0, 3.0, 3.0, color.RGBA{ .r = 255, .g = 0, .b = 0, .a = 255 });

    // Check inside the rectangle
    const inside = buffer.getPixel(3, 3);
    try testing.expectEqual(@as(u8, 255), inside.r);

    // Check outside the rectangle
    const outside = buffer.getPixel(0, 0);
    try testing.expectEqual(@as(u8, 255), outside.r);
    try testing.expectEqual(@as(u8, 255), outside.g);
    try testing.expectEqual(@as(u8, 255), outside.b);
}

test "PixelBuffer: clearRect" {
    const allocator = testing.allocator;

    const buffer = try PixelBuffer.init(10, 10, allocator);
    defer buffer.deinit();

    buffer.clear(color.RGBA{ .r = 100, .g = 100, .b = 100, .a = 255 });

    // Clear a rectangle
    buffer.clearRect(2.0, 2.0, 3.0, 3.0);

    // Check cleared area is transparent
    const cleared = buffer.getPixel(3, 3);
    try testing.expectEqual(@as(u8, 0), cleared.a);

    // Check outside is still gray
    const outside = buffer.getPixel(0, 0);
    try testing.expectEqual(@as(u8, 100), outside.r);
}

test "PixelBuffer: initialized transparent and checked size" {
    const buffer = try PixelBuffer.init(2, 2, testing.allocator);
    defer buffer.deinit();
    for (buffer.pixels) |byte| try testing.expectEqual(@as(u8, 0), byte);
    try std.testing.expectError(error.Overflow, PixelBuffer.init(std.math.maxInt(u32), std.math.maxInt(u32), testing.allocator));
}

test "PixelBuffer: straight alpha over transparent" {
    const buffer = try PixelBuffer.init(1, 1, testing.allocator);
    defer buffer.deinit();
    buffer.fillRect(0, 0, 1, 1, .{ .r = 255, .g = 32, .b = 0, .a = 128 });
    const pixel = buffer.getPixel(0, 0);
    try testing.expectEqual(@as(u8, 255), pixel.r);
    try testing.expectEqual(@as(u8, 32), pixel.g);
    try testing.expectEqual(@as(u8, 128), pixel.a);
}

test "PixelBuffer: negative and extreme rectangle bounds" {
    const buffer = try PixelBuffer.init(4, 4, testing.allocator);
    defer buffer.deinit();
    buffer.fillRect(3, 3, -2, -2, color.RGBA.Named.white);
    try testing.expectEqual(@as(u8, 255), buffer.getPixel(1, 1).a);
    try testing.expectEqual(@as(u8, 0), buffer.getPixel(3, 3).a);
    buffer.clearRect(std.math.nan(f64), 0, 4, 4);
    try testing.expectEqual(@as(u8, 255), buffer.getPixel(1, 1).a);
    buffer.clearRect(-1e100, -1e100, 2e100, 2e100);
    for (buffer.pixels) |byte| try testing.expectEqual(@as(u8, 0), byte);
}
