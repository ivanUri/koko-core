// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: gyroscope.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GyroscopeSensorOptions",
    .name = "GyroscopeSensorOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "gyroscope.idl",
    .source_line = 16,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "SensorOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/GyroscopeSensorOptions/dictionary-member/referenceFrame/023c840784ef0fbe8798fe75", .name = "referenceFrame", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"referenceFrame\",\"static\":false,\"special\":[],\"type\":\"GyroscopeLocalCoordinateSystem\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/GyroscopeLocalCoordinateSystem", .kind = .@"enum", .native_kind = .@"enum", .idl = "GyroscopeLocalCoordinateSystem", .name = "GyroscopeLocalCoordinateSystem", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"device\"", .source_file = "gyroscope.idl", .source_line = 17, .structural_status = .integrated }},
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
