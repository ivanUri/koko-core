//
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

const Blob = @import("../fileapi/Blob.zig");
const ImageBitmap = @import("ImageBitmap.zig");
const OffscreenCanvasRenderingContext2D = @import("OffscreenCanvasRenderingContext2D.zig");
const WebGLRenderingContext = @import("WebGLRenderingContext.zig");
const WebGL2RenderingContext = @import("WebGL2RenderingContext.zig").WebGL2RenderingContext;

const Execution = js.Execution;
const EventTarget = @import("../event/EventTarget.zig");

/// https://developer.mozilla.org/en-US/docs/Web/API/OffscreenCanvas
const OffscreenCanvas = @This();

/// Since there's no base class rendering contexts inherit from,
/// we're using tagged union.
const DrawingContext = union(enum) {
    @"2d": *OffscreenCanvasRenderingContext2D,
    webgl: *WebGLRenderingContext,
    webgl2: *WebGL2RenderingContext,
};

_proto: *EventTarget,
_width: u32,
_height: u32,
_cached: ?DrawingContext = null,

pub fn constructor(width: u32, height: u32, exec: *Execution) !*OffscreenCanvas {
    return exec._factory.eventTarget(OffscreenCanvas{
        ._proto = undefined,
        ._width = width,
        ._height = height,
    });
}

pub fn asEventTarget(self: *OffscreenCanvas) *EventTarget {
    return self._proto;
}

pub fn getWidth(self: *const OffscreenCanvas) u32 {
    return self._width;
}

pub fn setWidth(self: *OffscreenCanvas, value: u32) void {
    self._width = value;
}

pub fn getHeight(self: *const OffscreenCanvas) u32 {
    return self._height;
}

pub fn setHeight(self: *OffscreenCanvas, value: u32) void {
    self._height = value;
}

pub fn getContext(self: *OffscreenCanvas, context_type: []const u8, options: ?js.Value, exec: *Execution) !?DrawingContext {
    _ = options;
    // Per spec: once a context type is bound, return the same object or null for mismatched type.
    if (self._cached) |cached| {
        const matches = switch (cached) {
            .@"2d" => std.mem.eql(u8, context_type, "2d"),
            .webgl => std.mem.eql(u8, context_type, "webgl") or std.mem.eql(u8, context_type, "experimental-webgl"),
            .webgl2 => std.mem.eql(u8, context_type, "webgl2"),
        };
        return if (matches) cached else null;
    }

    const drawing_context: DrawingContext = blk: {
        if (std.mem.eql(u8, context_type, "2d")) {
            const ctx = try exec._factory.create(OffscreenCanvasRenderingContext2D{
                ._canvas = self,
            });
            break :blk .{ .@"2d" = ctx };
        }
        // There is no compositor/GPU in the headless runtime.  Do not expose
        // a partial WebGL context: callers must receive the standard null
        // capability signal and choose a CPU/non-WebGL path.
        if (std.mem.eql(u8, context_type, "webgl") or std.mem.eql(u8, context_type, "experimental-webgl")) {
            return null;
        }
        if (std.mem.eql(u8, context_type, "webgl2")) {
            return null;
        }
        return null;
    };

    self._cached = drawing_context;
    return drawing_context;
}

/// Returns a Promise that resolves to a Blob containing the image.
/// Since we have no actual rendering, this returns an empty blob.
pub fn convertToBlob(_: *OffscreenCanvas, exec: *Execution) !js.Promise {
    const blob = try Blob.init(null, null, exec.context.page);
    return exec.context.local.?.resolvePromise(blob);
}

/// Hands the rendered content to a new bitmap. The offscreen 2D context does
/// not rasterize, so the bitmap is transparent.
pub fn transferToImageBitmap(self: *OffscreenCanvas, exec: *Execution) !*ImageBitmap {
    if (self._cached == null) return error.InvalidStateError;
    return ImageBitmap.init(self._width, self._height, exec.context.page);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(OffscreenCanvas);

    pub const Meta = struct {
        pub const name = "OffscreenCanvas";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const constructor = bridge.constructor(OffscreenCanvas.constructor, .{});
    pub const width = bridge.accessor(OffscreenCanvas.getWidth, OffscreenCanvas.setWidth, .{});
    pub const height = bridge.accessor(OffscreenCanvas.getHeight, OffscreenCanvas.setHeight, .{});
    pub const getContext = bridge.function(OffscreenCanvas.getContext, .{});
    pub const convertToBlob = bridge.function(OffscreenCanvas.convertToBlob, .{});
    pub const transferToImageBitmap = bridge.function(OffscreenCanvas.transferToImageBitmap, .{ .dom_exception = true });
};

const testing = @import("../../../../testing/testing.zig");
test "WebApi: OffscreenCanvas" {
    try testing.htmlRunner("canvas/offscreen_canvas.html", .{});
}

test "WebApi: OffscreenCanvas context keeps its canvas" {
    try testing.htmlRunner("regression/offscreen_canvas_context_canvas.html", .{});
}
