// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cross-origin-storage.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CrossOriginStorageGetFileHandleOptions",
    .name = "CrossOriginStorageGetFileHandleOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "cross-origin-storage.idl",
    .source_line = 18,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/CrossOriginStorageGetFileHandleOptions/dictionary-member/create/864f6b47007091beeef74865", .name = "create", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"create\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cross-origin-storage.idl", .source_line = 19, .structural_status = .integrated },
        .{ .id = "dictionary/CrossOriginStorageGetFileHandleOptions/operation/anonymous/17bc02bc081595bf6da36f01", .name = "", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(DOMString or sequence<DOMString>)\",\"returnType\":\"(DOMString or sequence<DOMString>)\",\"arguments\":[{\"type\":\"DOMString or sequence<DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{ .{ .name = ">", .type = .{ .kind = .external, .native_kind = .reference, .idl = "DOMString or sequence<DOMString", .name = "DOMString or sequence<DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cross-origin-storage.idl", .source_line = 20, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
