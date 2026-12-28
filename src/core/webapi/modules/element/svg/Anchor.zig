const js = @import("../../../../js/js.zig");
const Frame = @import("../../../../browser/Frame.zig");
const collections = @import("../../collections/collections.zig");
const Graphics = @import("Graphics.zig");
const reflect = @import("reflect.zig");

const Anchor = @This();
_proto: *Graphics,

fn getRelList(self: *Anchor, frame: *Frame) !?*collections.DOMTokenList {
    return reflect.elementOf(self).getRelList(frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Anchor);

    pub const Meta = struct {
        pub const name = "SVGAElement";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const href = bridge.accessor(reflect.string(Anchor, "href"), null, .{});
    pub const target = bridge.accessor(reflect.string(Anchor, "target"), null, .{});
    pub const relList = bridge.accessor(Anchor.getRelList, null, .{ .null_as_undefined = true });
};
