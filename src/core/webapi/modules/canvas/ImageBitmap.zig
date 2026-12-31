//! ImageBitmap and createImageBitmap(). Pixels exist only for sources that have
//! them (canvas, ImageData, another bitmap). There is no image codec, so bitmaps
//! made from encoded images report their real size and are transparent.

const std = @import("std");
const js = @import("../../../js/js.zig");
const Page = @import("../../../browser/Page.zig");

const Blob = @import("../fileapi/Blob.zig");
const Element = @import("../dom/Element.zig");
const ImageData = @import("ImageData.zig");
const OffscreenCanvas = @import("OffscreenCanvas.zig");
const Canvas = @import("../element/html/Canvas.zig");
const Image = @import("../element/html/Image.zig");
const RC = @import("../../../../support/rc.zig").RC;

const ImageBitmap = @This();

pub const _prototype_root = true;

/// Keeps a hostile resize from exhausting memory.
const max_pixels: u64 = 8192 * 8192;

_rc: RC(u32),
_arena: std.mem.Allocator,
_width: u32,
_height: u32,
/// RGBA rows. Null when the source had no decodable pixels.
_pixels: ?[]const u8 = null,
_closed: bool = false,

/// What a source contributes: its size and, when known, its pixels.
pub const Source = struct {
    width: u32,
    height: u32,
    pixels: ?[]const u8 = null,
};

const Crop = struct { x: i64, y: i64, width: i64, height: i64 };

const Options = struct {
    resize_width: ?u32 = null,
    resize_height: ?u32 = null,
    flip_y: bool = false,
};

/// The two overloads are (source, options) and (source, sx, sy, sw, sh, options).
pub fn create(
    source: js.Value,
    first: ?js.Value,
    sy: ?i32,
    sw: ?i32,
    sh: ?i32,
    last: ?js.Value,
    local: *const js.Local,
    page: *Page,
) !js.Promise {
    var crop: ?Crop = null;
    var options_value = first;
    if (sy != null) {
        const x = try (first orelse return error.TypeError).toZig(i32);
        crop = .{
            .x = x,
            .y = sy.?,
            .width = sw orelse return error.TypeError,
            .height = sh orelse return error.TypeError,
        };
        options_value = last;
    }

    if (crop) |c| {
        if (c.width == 0 or c.height == 0) {
            return local.rejectPromise(.{ .range_error = "The crop rectangle is empty" });
        }
    }

    const options = try parseOptions(options_value);
    const found = (try readSource(source, local)) orelse return invalidState(local);
    const bitmap = fromSource(found, crop, options, page) catch |err| switch (err) {
        error.InvalidStateError => return invalidState(local),
        else => return err,
    };
    return local.resolvePromise(bitmap);
}

fn invalidState(local: *const js.Local) js.Promise {
    return local.rejectPromise(.{ .dom_exception = .{ .err = error.InvalidStateError } });
}

fn parseOptions(value: ?js.Value) !Options {
    var options = Options{};
    const v = value orelse return options;
    if (v.isNullOrUndefined()) return options;
    if (!v.isObject()) return error.TypeError;
    const object = v.toObject();

    const width = try object.get("resizeWidth");
    if (!width.isUndefined()) options.resize_width = try width.toZig(u32);
    const height = try object.get("resizeHeight");
    if (!height.isUndefined()) options.resize_height = try height.toZig(u32);
    const orientation = try object.get("imageOrientation");
    if (!orientation.isUndefined()) {
        options.flip_y = std.mem.eql(u8, try orientation.toStringSlice(), "flipY");
    }
    return options;
}

/// Null means the source is in a state that cannot produce a bitmap.
pub fn readSource(source: js.Value, local: *const js.Local) !?Source {
    if (!source.isObject()) return error.TypeError;

    if (source.toZig(*ImageBitmap)) |bitmap| {
        if (bitmap._closed) return null;
        return .{ .width = bitmap._width, .height = bitmap._height, .pixels = bitmap._pixels };
    } else |_| {}

    if (source.toZig(*ImageData)) |image| {
        return .{ .width = image._width, .height = image._height, .pixels = image.bytes(local) };
    } else |_| {}

    if (source.toZig(*Blob)) |blob| {
        const size = Image.encodedImageDimensions(blob._slice) orelse return null;
        return .{ .width = size.w, .height = size.h };
    } else |_| {}

    if (source.toZig(*OffscreenCanvas)) |canvas| {
        if (canvas._width == 0 or canvas._height == 0) return null;
        return .{ .width = canvas._width, .height = canvas._height };
    } else |_| {}

    const element = source.toZig(*Element) catch return error.TypeError;
    if (element.is(Canvas)) |canvas| {
        const width = canvas.getWidth();
        const height = canvas.getHeight();
        if (width == 0 or height == 0) return null;
        // An oversized canvas has an empty bitmap: no pixels to sample.
        const pixels = if (canvas._pixel_buffer) |buffer|
            if (buffer.pixels.len == 0) null else buffer.pixels
        else
            null;
        return .{ .width = width, .height = height, .pixels = pixels };
    }
    if (element.is(Image)) |image| {
        if (image._natural_width == 0 or image._natural_height == 0) return null;
        return .{ .width = image._natural_width, .height = image._natural_height };
    }
    // Video frames are never decoded, and other elements are not image sources.
    return null;
}

fn scaled(value: u32, numerator: u32, denominator: u32) u32 {
    const product = @as(u64, value) * numerator;
    return std.math.cast(u32, (product + denominator - 1) / denominator) orelse std.math.maxInt(u32);
}

fn fromSource(source: Source, crop: ?Crop, options: Options, page: *Page) !*ImageBitmap {
    var rect = crop orelse Crop{ .x = 0, .y = 0, .width = source.width, .height = source.height };
    // A negative extent selects the area on the other side of the origin.
    if (rect.width < 0) {
        rect.x += rect.width;
        rect.width = -rect.width;
    }
    if (rect.height < 0) {
        rect.y += rect.height;
        rect.height = -rect.height;
    }

    const crop_width: u32 = @intCast(rect.width);
    const crop_height: u32 = @intCast(rect.height);
    const width = options.resize_width orelse
        if (options.resize_height) |h| scaled(crop_width, h, crop_height) else crop_width;
    const height = options.resize_height orelse
        if (options.resize_width) |w| scaled(crop_height, w, crop_width) else crop_height;
    if (width == 0 or height == 0) return error.InvalidStateError;

    const self = try init(width, height, page);
    errdefer self.deinit(page);

    const pixels = source.pixels orelse return self;
    if (@as(u64, width) * height > max_pixels) return error.InvalidStateError;

    const output = try self._arena.alloc(u8, @as(usize, width) * height * 4);
    @memset(output, 0);
    for (0..height) |y| {
        const row = if (options.flip_y) height - 1 - y else y;
        const sy = rect.y + @as(i64, @intCast(@as(u64, row) * crop_height / height));
        if (sy < 0 or sy >= source.height) continue;
        for (0..width) |x| {
            const sx = rect.x + @as(i64, @intCast(@as(u64, x) * crop_width / width));
            if (sx < 0 or sx >= source.width) continue;
            const from = (@as(usize, @intCast(sy)) * source.width + @as(usize, @intCast(sx))) * 4;
            const to = (y * width + x) * 4;
            @memcpy(output[to..][0..4], pixels[from..][0..4]);
        }
    }
    self._pixels = output;
    return self;
}

/// A transparent bitmap of the given size.
pub fn init(width: u32, height: u32, page: *Page) !*ImageBitmap {
    const arena = try page.getArena(.large, "ImageBitmap");
    errdefer page.releaseArena(arena);

    const self = try arena.create(ImageBitmap);
    self.* = .{ ._rc = .{}, ._arena = arena, ._width = width, ._height = height };
    return self;
}

pub fn deinit(self: *ImageBitmap, page: *Page) void {
    page.releaseArena(self._arena);
}

pub fn releaseRef(self: *ImageBitmap, page: *Page) void {
    self._rc.release(self, page);
}

pub fn acquireRef(self: *ImageBitmap) void {
    self._rc.acquire();
}

pub fn getWidth(self: *const ImageBitmap) u32 {
    return if (self._closed) 0 else self._width;
}

pub fn getHeight(self: *const ImageBitmap) u32 {
    return if (self._closed) 0 else self._height;
}

pub fn close(self: *ImageBitmap) void {
    self._closed = true;
    self._pixels = null;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(ImageBitmap);

    pub const Meta = struct {
        pub const name = "ImageBitmap";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const width = bridge.accessor(ImageBitmap.getWidth, null, .{});
    pub const height = bridge.accessor(ImageBitmap.getHeight, null, .{});
    pub const close = bridge.function(ImageBitmap.close, .{});
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: ImageBitmap" {
    try testing.htmlRunner("canvas/image_bitmap.html", .{});
}
