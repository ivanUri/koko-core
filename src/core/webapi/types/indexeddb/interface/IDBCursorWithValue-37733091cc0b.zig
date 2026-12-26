// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: IndexedDB.idl:215
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/IDBCursorWithValue",
    .name = "IDBCursorWithValue",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "IndexedDB.idl",
    .source_line = 215,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "IDBCursor",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "IDBCursorWithValue/attribute/value/979f5a2a306dc8e8a6b00afa", .name = "value", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 216, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
