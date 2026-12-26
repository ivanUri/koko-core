// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: IndexedDB.idl:131
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IDBIndexParameters",
    .name = "IDBIndexParameters",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "IndexedDB.idl",
    .source_line = 131,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IDBIndexParameters/dictionary-member/multiEntry/d97229f0e694d1ec320e75f5", .name = "multiEntry", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"multiEntry\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "IndexedDB.idl", .source_line = 133, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IDBIndexParameters/dictionary-member/unique/e99701c12a9a14f109677d3b", .name = "unique", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"unique\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "IndexedDB.idl", .source_line = 132, .structural_status = .integrated }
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
