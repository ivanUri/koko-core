// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wasm-js-api.idl:145
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Exception",
    .name = "Exception",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "wasm-js-api.idl",
    .source_line = 145,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "Exception/attribute/stack/ad762e27664ad320c3f71156", .name = "stack", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"stack\",\"static\":false,\"special\":[],\"type\":\"(DOMString or undefined)\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 149, .structural_status = .integrated },
        .{ .id = "Exception/constructor/constructor/2fa2ad4ec791bf27a7390d7d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"Tag\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"sequence<any>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ExceptionOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "exceptionTag", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Tag", .name = "Tag", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "payload", .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "ExceptionOptions", .name = "ExceptionOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 146, .structural_status = .integrated },
        .{ .id = "Exception/operation/getArg/0f40ef8d5d5a81cecde62acd", .name = "getArg", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getArg\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":\"any\",\"arguments\":[{\"type\":\"Tag\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[{\"name\":\"EnforceRange\"}]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .arguments = &.{ .{ .name = "exceptionTag", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Tag", .name = "Tag", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "index", .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[{\"name\":\"EnforceRange\"}]" } }, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 147, .structural_status = .integrated },
        .{ .id = "Exception/operation/is/026c1d8ff0e1a135d17c709f", .name = "is", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"is\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"Tag\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "exceptionTag", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "Tag", .name = "Tag", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 148, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
