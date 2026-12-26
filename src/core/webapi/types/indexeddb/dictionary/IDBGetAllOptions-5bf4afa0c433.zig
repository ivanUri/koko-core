// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: IndexedDB.idl:136
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IDBGetAllOptions",
    .name = "IDBGetAllOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "IndexedDB.idl",
    .source_line = 136,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IDBGetAllOptions/dictionary-member/count/11acc1de3c3eb903bc80b70e", .name = "count", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"count\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 138, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IDBGetAllOptions/dictionary-member/direction/7929003a94b1a446a783feb7", .name = "direction", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"direction\",\"static\":false,\"special\":[],\"type\":\"IDBCursorDirection\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/IDBCursorDirection", .kind = .enum, .native_kind = .enum, .idl = "IDBCursorDirection", .name = "IDBCursorDirection", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"next\"", .source_file = "IndexedDB.idl", .source_line = 139, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IDBGetAllOptions/dictionary-member/query/0185812eb3c0d033f76c79f7", .name = "query", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"query\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "IndexedDB.idl", .source_line = 137, .structural_status = .integrated }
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
