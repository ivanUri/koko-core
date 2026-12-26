// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: orientation-sensor.idl:9
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/OrientationSensor",
    .name = "OrientationSensor",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "orientation-sensor.idl",
    .source_line = 9,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Sensor",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "OrientationSensor/attribute/quaternion/043b19c3ba717498ea650cb8", .name = "quaternion", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"quaternion\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<double>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = true, .children = &.{ .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-sensor.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "OrientationSensor/operation/populateMatrix/f936ea0005c64a9162d8871e", .name = "populateMatrix", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"populateMatrix\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"RotationMatrixType\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "targetMatrix", .type = .{ .id = "webref/typedef/RotationMatrixType", .kind = .typedef, .native_kind = .typedef, .idl = "RotationMatrixType", .name = "RotationMatrixType", .nullable = false, .target = &.{ .id = "union/251144ea6f5aa6a61c3b3504", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "orientation-sensor.idl", .source_line = 11, .structural_status = .integrated }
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
