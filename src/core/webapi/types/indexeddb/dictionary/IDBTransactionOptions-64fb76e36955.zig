// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: IndexedDB.idl:88
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IDBTransactionOptions",
    .name = "IDBTransactionOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "IndexedDB.idl",
    .source_line = 88,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/IDBTransactionOptions/dictionary-member/durability/7aca41fa447add4bb24a9fd0", .name = "durability", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"durability\",\"static\":false,\"special\":[],\"type\":\"IDBTransactionDurability\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/IDBTransactionDurability", .kind = .@"enum", .native_kind = .@"enum", .idl = "IDBTransactionDurability", .name = "IDBTransactionDurability", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"default\"", .source_file = "IndexedDB.idl", .source_line = 89, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
