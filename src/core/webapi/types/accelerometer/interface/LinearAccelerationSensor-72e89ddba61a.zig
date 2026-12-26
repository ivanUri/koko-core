// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: accelerometer.idl:21
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LinearAccelerationSensor",
    .name = "LinearAccelerationSensor",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "accelerometer.idl",
    .source_line = 21,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Accelerometer",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "LinearAccelerationSensor/constructor/constructor/a7ba75a579f09529a18de5c7", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"AccelerometerSensorOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/AccelerometerSensorOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "AccelerometerSensorOptions", .name = "AccelerometerSensorOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "accelerometer.idl", .source_line = 22, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
