const js = @import("../../../js/js.zig");
const Frame = @import("../../../browser/Frame.zig");
const Sensor = @import("../generic-sensor/Sensor.zig");

const GravitySensor = @This();

_proto: *Sensor,

pub fn initWebIDL(options: ?Sensor.InitDictionary, frame: *Frame) !*GravitySensor {
    const self = try frame._factory.sensor(GravitySensor{ ._proto = undefined });
    const fields = if (options) |arg| arg.value else Sensor.Options{};
    try self._proto.configure(fields.frequency);
    return self;
}

pub const JsApi = struct {
    pub const bridge = js.Bridge(GravitySensor);

    pub const Meta = struct {
        pub const name = "GravitySensor";
        pub const exposure_contexts = &.{"Window"};
        pub const secure_context = true;
        pub const prototype_chain = bridge.prototypeChain();
        pub var class_id: bridge.ClassId = undefined;
        pub const enumerable = false;
    };

    pub const Prototype = Sensor;

    pub const constructor = bridge.constructor(GravitySensor.initWebIDL, .{ .dom_exception = true });
};
