// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: ambient-light.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AmbientLightSensor",
    .name = "AmbientLightSensor",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "ambient-light.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Sensor",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "AmbientLightSensor/attribute/illuminance/653dac5a2a8c273b65106beb", .name = "illuminance", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"illuminance\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "ambient-light.idl", .source_line = 9, .structural_status = .integrated },
        .{ .id = "AmbientLightSensor/constructor/constructor/a0946ddeb5963d264ede9475", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"SensorOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "sensorOptions", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "SensorOptions", .name = "SensorOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "ambient-light.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
