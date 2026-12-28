const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Sensor = @import("../generic-sensor/Sensor.zig");

const Gyroscope = @This();

_proto: *Sensor,

pub fn initWebIDL(options: ?Sensor.InitDictionary, frame: *Frame) !*Gyroscope {
    const self = try frame._factory.sensor(Gyroscope{ ._proto = undefined });
    const fields = if (options) |arg| arg.value else Sensor.Options{};
    try self._proto.configure(fields.frequency);
    return self;
}

pub fn getX(self: *const Gyroscope) ?f64 {
    return self._proto.getAxis(0);
}
pub fn getY(self: *const Gyroscope) ?f64 {
    return self._proto.getAxis(1);
}
pub fn getZ(self: *const Gyroscope) ?f64 {
    return self._proto.getAxis(2);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(Gyroscope);
    pub const Meta = struct {
        pub const name = "Gyroscope";
        pub const exposure_contexts = &.{"Window"};
        pub const secure_context = true;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const Prototype = Sensor;
    pub const constructor = bridge.constructor(Gyroscope.initWebIDL, .{ .dom_exception = true });
    pub const x = bridge.accessor(Gyroscope.getX, null, .{});
    pub const y = bridge.accessor(Gyroscope.getY, null, .{});
    pub const z = bridge.accessor(Gyroscope.getZ, null, .{});
};
