// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: input-device-capabilities.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/InputDeviceCapabilitiesInit",
    .name = "InputDeviceCapabilitiesInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "input-device-capabilities.idl",
    .source_line = 13,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/InputDeviceCapabilitiesInit/dictionary-member/firesTouchEvents/df980f855d3e541b2ff14eb3", .name = "firesTouchEvents", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"firesTouchEvents\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "input-device-capabilities.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/InputDeviceCapabilitiesInit/dictionary-member/pointerMovementScrolls/384074521bab3b5aff0f9a33", .name = "pointerMovementScrolls", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pointerMovementScrolls\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "input-device-capabilities.idl", .source_line = 15, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
