// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geolocation.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PositionOptions",
    .name = "PositionOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "geolocation.idl",
    .source_line = 35,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PositionOptions/dictionary-member/enableHighAccuracy/9776e69195d9f3afbdd8c2b6", .name = "enableHighAccuracy", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"enableHighAccuracy\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "geolocation.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PositionOptions/dictionary-member/maximumAge/3c0b239b3a637de23d7e00cd", .name = "maximumAge", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maximumAge\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "geolocation.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PositionOptions/dictionary-member/timeout/9f9bdc8e11c3b7f0d9d0c560", .name = "timeout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timeout\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0 xFFFFFFFF", .source_file = "geolocation.idl", .source_line = 37, .structural_status = .integrated }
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
