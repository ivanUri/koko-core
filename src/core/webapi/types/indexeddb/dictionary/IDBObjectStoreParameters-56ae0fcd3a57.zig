// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: IndexedDB.idl:92
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IDBObjectStoreParameters",
    .name = "IDBObjectStoreParameters",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "IndexedDB.idl",
    .source_line = 92,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IDBObjectStoreParameters/dictionary-member/autoIncrement/c926732ed4228d7badb73204", .name = "autoIncrement", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"autoIncrement\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "IndexedDB.idl", .source_line = 94, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IDBObjectStoreParameters/operation/anonymous/17bc02bc081595bf6da36f01", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(DOMString or sequence<DOMString>)?keyPath=\",\"returnType\":\"(DOMString or sequence<DOMString>)?keyPath=\",\"arguments\":[{\"type\":\"DOMString or sequence<DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(DOMString or sequence<DOMString>)?keyPath=", .kind = .external, .native_kind = .reference, .idl = "(DOMString or sequence<DOMString>)?keyPath=", .name = "(DOMString or sequence<DOMString>)?keyPath=", .nullable = false }, .return_type = .{ .id = "external/(DOMString or sequence<DOMString>)?keyPath=", .kind = .external, .native_kind = .reference, .idl = "(DOMString or sequence<DOMString>)?keyPath=", .name = "(DOMString or sequence<DOMString>)?keyPath=", .nullable = false }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/DOMString or sequence<DOMString", .kind = .external, .native_kind = .reference, .idl = "DOMString or sequence<DOMString", .name = "DOMString or sequence<DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "IndexedDB.idl", .source_line = 93, .structural_status = .integrated }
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
