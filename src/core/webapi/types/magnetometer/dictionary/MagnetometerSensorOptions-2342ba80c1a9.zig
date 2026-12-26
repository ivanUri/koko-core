// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: magnetometer.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MagnetometerSensorOptions",
    .name = "MagnetometerSensorOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "magnetometer.idl",
    .source_line = 17,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "SensorOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/MagnetometerSensorOptions/dictionary-member/referenceFrame/023c840784ef0fbe8798fe75", .name = "referenceFrame", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"referenceFrame\",\"static\":false,\"special\":[],\"type\":\"MagnetometerLocalCoordinateSystem\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MagnetometerLocalCoordinateSystem", .kind = .@"enum", .native_kind = .@"enum", .idl = "MagnetometerLocalCoordinateSystem", .name = "MagnetometerLocalCoordinateSystem", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"device\"", .source_file = "magnetometer.idl", .source_line = 18, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
