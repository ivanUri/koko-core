// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: pointerevents.idl:102
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WheelEventInit",
    .name = "WheelEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "pointerevents.idl",
    .source_line = 102,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MouseEventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/WheelEventInit/dictionary-member/deltaMode/d415f96f61ca3e3805bcb68d", .name = "deltaMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"deltaMode\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "pointerevents.idl", .source_line = 106, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WheelEventInit/dictionary-member/deltaX/eee88e5e829240171ffef979", .name = "deltaX", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"deltaX\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "pointerevents.idl", .source_line = 103, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WheelEventInit/dictionary-member/deltaY/48e00d3a95928b833e0fa28b", .name = "deltaY", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"deltaY\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "pointerevents.idl", .source_line = 104, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WheelEventInit/dictionary-member/deltaZ/380bb82b64539203ac510c4f", .name = "deltaZ", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"deltaZ\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "pointerevents.idl", .source_line = 105, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WheelEventInit/dictionary-member/momentum/e11040340e98f964bc9d7aaa", .name = "momentum", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"momentum\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "pointerevents.idl", .source_line = 107, .structural_status = .integrated }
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
