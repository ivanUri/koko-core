const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Sensor = @import("../generic-sensor/Sensor.zig");

const UncalibratedMagnetometer = @This();

_proto: *Sensor,

pub fn initWebIDL(options: ?Sensor.InitDictionary, frame: *Frame) !*UncalibratedMagnetometer {
    const self = try frame._factory.sensor(UncalibratedMagnetometer{ ._proto = undefined });
    const fields = if (options) |arg| arg.value else Sensor.Options{};
    try self._proto.configure(fields.frequency);
    return self;
}

pub fn getX(self: *const UncalibratedMagnetometer) ?f64 {
    return self._proto.getAxis(0);
}
pub fn getXBias(self: *const UncalibratedMagnetometer) ?f64 {
    return self._proto.getBias(0);
}
pub fn getY(self: *const UncalibratedMagnetometer) ?f64 {
    return self._proto.getAxis(1);
}
pub fn getYBias(self: *const UncalibratedMagnetometer) ?f64 {
    return self._proto.getBias(1);
}
pub fn getZ(self: *const UncalibratedMagnetometer) ?f64 {
    return self._proto.getAxis(2);
}
pub fn getZBias(self: *const UncalibratedMagnetometer) ?f64 {
    return self._proto.getBias(2);
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(UncalibratedMagnetometer);
    pub const Meta = struct {
        pub const name = "UncalibratedMagnetometer";
        pub const exposure_contexts = &.{"Window"};
        pub const secure_context = true;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };
    pub const Prototype = Sensor;
    pub const constructor = bridge.constructor(UncalibratedMagnetometer.initWebIDL, .{ .dom_exception = true });
    pub const x = bridge.accessor(UncalibratedMagnetometer.getX, null, .{});
    pub const xBias = bridge.accessor(UncalibratedMagnetometer.getXBias, null, .{});
    pub const y = bridge.accessor(UncalibratedMagnetometer.getY, null, .{});
    pub const yBias = bridge.accessor(UncalibratedMagnetometer.getYBias, null, .{});
    pub const z = bridge.accessor(UncalibratedMagnetometer.getZ, null, .{});
    pub const zBias = bridge.accessor(UncalibratedMagnetometer.getZBias, null, .{});
};
