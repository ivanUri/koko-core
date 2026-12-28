const js = @import("../../../js/js.zig");
const Execution = js.Execution;

const Canvas = @import("../element/html/Canvas.zig");
const ImageBitmap = @import("ImageBitmap.zig");

/// https://html.spec.whatwg.org/multipage/canvas.html#the-imagebitmap-rendering-context
const ImageBitmapRenderingContext = @This();

_canvas: *Canvas,

pub fn getCanvas(self: *const ImageBitmapRenderingContext) *Canvas {
    return self._canvas;
}

/// Moves the bitmap into the canvas, which takes its size. Null clears it.
pub fn transferFromImageBitmap(self: *ImageBitmapRenderingContext, bitmap: ?*ImageBitmap, exec: *const Execution) !void {
    const canvas = self._canvas;
    // Only a document canvas element hands out this context.
    const frame = switch (exec.context.global) {
        .frame => |frame| frame,
        .worker => return error.InvalidStateError,
    };
    const source = bitmap orelse {
        canvas._pixel_buffer = null;
        return;
    };
    if (source._closed) return error.InvalidStateError;

    try canvas.setWidth(source._width, frame);
    try canvas.setHeight(source._height, frame);
    canvas._pixel_buffer = null;
    if (source._pixels) |pixels| {
        const buffer = try canvas.getOrCreatePixelBuffer(frame);
        if (buffer.pixels.len == pixels.len) @memcpy(buffer.pixels, pixels);
    }
    source.close();
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(ImageBitmapRenderingContext);

    pub const Meta = struct {
        pub const name = "ImageBitmapRenderingContext";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const canvas = bridge.accessor(ImageBitmapRenderingContext.getCanvas, null, .{});
    pub const transferFromImageBitmap = bridge.function(ImageBitmapRenderingContext.transferFromImageBitmap, .{ .dom_exception = true });
};
