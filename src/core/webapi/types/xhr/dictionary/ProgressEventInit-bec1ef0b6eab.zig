// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: xhr.idl:95
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ProgressEventInit",
    .name = "ProgressEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "xhr.idl",
    .source_line = 95,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ProgressEventInit/dictionary-member/lengthComputable/72ebf9b8fbf1c2bba7d4631d", .name = "lengthComputable", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lengthComputable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "xhr.idl", .source_line = 96, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProgressEventInit/dictionary-member/loaded/dc15f85fed1783e5adcd1099", .name = "loaded", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"loaded\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "xhr.idl", .source_line = 97, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProgressEventInit/dictionary-member/total/baee3a45710610b9571dd332", .name = "total", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"total\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "xhr.idl", .source_line = 98, .structural_status = .integrated }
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
