const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Hook = @import("values.zig").Hook;

const Number = @This();
_value: f32 = 0,
_read_only: bool = false,
_hook: ?Hook = null,

pub fn getValue(self: *const Number) f32 {
    return self._value;
}

pub fn setValue(self: *Number, value: f32, frame: *Frame) !void {
    if (self._read_only) return error.NoModificationAllowed;
    self._value = value;
    if (self._hook) |hook| try hook.run(frame);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Number);

    pub const Meta = struct {
        pub const name = "SVGNumber";
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
    };

    pub const value = bridge.accessor(Number.getValue, Number.setValue, .{ .dom_exception = true });
};
