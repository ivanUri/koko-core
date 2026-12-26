// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:90
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/NavigationPreloadState",
    .name = "NavigationPreloadState",
    .kind = .dictionary,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 90,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/NavigationPreloadState/dictionary-member/enabled/7c1dd5ab96ef302ef2b3c61a", .name = "enabled", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"enabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "service-workers.idl", .source_line = 91, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NavigationPreloadState/dictionary-member/headerValue/a9800ab531229a445bb65c0c", .name = "headerValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"headerValue\",\"static\":false,\"special\":[],\"type\":\"ByteString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/ByteString", .kind = .builtin, .native_kind = .string, .idl = "ByteString", .name = "ByteString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 92, .structural_status = .integrated }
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
