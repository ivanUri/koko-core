// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: IndexedDB.idl:38
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IDBVersionChangeEventInit",
    .name = "IDBVersionChangeEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "IndexedDB.idl",
    .source_line = 38,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IDBVersionChangeEventInit/dictionary-member/newVersion/db5c7fad9766d1b13e8e88ea", .name = "newVersion", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"newVersion\",\"static\":false,\"special\":[],\"type\":\"unsigned long long?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "IndexedDB.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IDBVersionChangeEventInit/dictionary-member/oldVersion/d4ce9625bb73a997c9786b0e", .name = "oldVersion", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"oldVersion\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "IndexedDB.idl", .source_line = 39, .structural_status = .integrated }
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
