const js = @import("../../../../js/js.zig");
const Geometry = @import("Geometry.zig");
const reflect = @import("reflect.zig");

const Rect = @This();
_proto: *Geometry,

pub const JsApi = struct {
    pub const bridge = js.Bridge(Rect);

    pub const Meta = struct {
        pub const name = "SVGRectElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const x = bridge.accessor(reflect.length(Rect, "x", .x, "0"), null, .{});
    pub const y = bridge.accessor(reflect.length(Rect, "y", .y, "0"), null, .{});
    pub const width = bridge.accessor(reflect.length(Rect, "width", .x, "0"), null, .{});
    pub const height = bridge.accessor(reflect.length(Rect, "height", .y, "0"), null, .{});
    pub const rx = bridge.accessor(reflect.length(Rect, "rx", .x, "0"), null, .{});
    pub const ry = bridge.accessor(reflect.length(Rect, "ry", .y, "0"), null, .{});
};
