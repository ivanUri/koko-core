// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Crypto",
    .name = "Crypto",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webcrypto.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "Crypto/attribute/subtle/5a7f1bdd0df5c2ebfa80f5b9", .name = "subtle", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"subtle\",\"static\":false,\"special\":[],\"type\":\"SubtleCrypto\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "SubtleCrypto", .name = "SubtleCrypto", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 12, .structural_status = .integrated },
        .{ .id = "Crypto/operation/getRandomValues/1d35519af30612a58239b84d", .name = "getRandomValues", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getRandomValues\",\"static\":false,\"special\":[],\"type\":\"ArrayBufferView\",\"returnType\":\"ArrayBufferView\",\"arguments\":[{\"type\":\"ArrayBufferView\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "ArrayBufferView", .name = "ArrayBufferView", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "ArrayBufferView", .name = "ArrayBufferView", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .arguments = &.{ .{ .name = "array", .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "ArrayBufferView", .name = "ArrayBufferView", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webcrypto.idl", .source_line = 13, .structural_status = .integrated },
        .{ .id = "Crypto/operation/randomUUID/1c114e9e905628acb0e36973", .name = "randomUUID", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"randomUUID\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":\"DOMString\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto.idl", .source_line = 14, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/webcrypto/Crypto.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
