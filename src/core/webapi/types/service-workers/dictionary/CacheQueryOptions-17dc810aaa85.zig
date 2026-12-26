// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:259
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CacheQueryOptions",
    .name = "CacheQueryOptions",
    .kind = .dictionary,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 259,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CacheQueryOptions/dictionary-member/ignoreMethod/4f085bf965f1b899a1d60689", .name = "ignoreMethod", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ignoreMethod\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "service-workers.idl", .source_line = 261, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CacheQueryOptions/dictionary-member/ignoreSearch/10236a89f3af842fd928a9b2", .name = "ignoreSearch", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ignoreSearch\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "service-workers.idl", .source_line = 260, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CacheQueryOptions/dictionary-member/ignoreVary/6b8b021979d95078235f7504", .name = "ignoreVary", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ignoreVary\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "service-workers.idl", .source_line = 262, .structural_status = .integrated }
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
