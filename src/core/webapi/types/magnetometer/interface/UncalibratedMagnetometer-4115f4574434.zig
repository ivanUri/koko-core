// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: magnetometer.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/UncalibratedMagnetometer",
    .name = "UncalibratedMagnetometer",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "magnetometer.idl",
    .source_line = 23,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Sensor",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "UncalibratedMagnetometer/attribute/x/4f0906128504dcce26d56686", .name = "x", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "magnetometer.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "UncalibratedMagnetometer/attribute/xBias/961f904c7c603b27b1d64573", .name = "xBias", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"xBias\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "magnetometer.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "UncalibratedMagnetometer/attribute/y/d2b31fdba5014c81b0b6219a", .name = "y", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "magnetometer.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "UncalibratedMagnetometer/attribute/yBias/a4c6ba9e0dc67aefc592631c", .name = "yBias", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"yBias\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "magnetometer.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "UncalibratedMagnetometer/attribute/z/e08aa58aa19195640187e1e4", .name = "z", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"z\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "magnetometer.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "UncalibratedMagnetometer/attribute/zBias/aa6dbd9f070d9addcd3e7aba", .name = "zBias", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"zBias\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "magnetometer.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "UncalibratedMagnetometer/constructor/constructor/76e0b39bc9a4edd9c286a8f4", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"MagnetometerSensorOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "sensorOptions", .type = .{ .id = "webref/dictionary/MagnetometerSensorOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "MagnetometerSensorOptions", .name = "MagnetometerSensorOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "magnetometer.idl", .source_line = 24, .structural_status = .integrated }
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
