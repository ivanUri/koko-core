// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CSSStyleSheetInit",
    .name = "CSSStyleSheetInit",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "cssom.idl",
    .source_line = 39,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CSSStyleSheetInit/dictionary-member/baseURL/9e32fd3d84b83e9bcb20261c", .name = "baseURL", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"baseURL\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "cssom.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSStyleSheetInit/dictionary-member/disabled/d134a258e6154f1f44ef9e35", .name = "disabled", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"disabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cssom.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSStyleSheetInit/operation/anonymous/7e36e81bbc122b90c6beda73", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(MediaList or DOMString)media=\",\"returnType\":\"(MediaList or DOMString)media=\",\"arguments\":[{\"type\":\"MediaList or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(MediaList or DOMString)media=", .kind = .external, .native_kind = .reference, .idl = "(MediaList or DOMString)media=", .name = "(MediaList or DOMString)media=", .nullable = false }, .return_type = .{ .id = "external/(MediaList or DOMString)media=", .kind = .external, .native_kind = .reference, .idl = "(MediaList or DOMString)media=", .name = "(MediaList or DOMString)media=", .nullable = false }, .arguments = &.{ .{ .name = "DOMString", .type = .{ .id = "external/MediaList or", .kind = .external, .native_kind = .reference, .idl = "MediaList or", .name = "MediaList or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cssom.idl", .source_line = 41, .structural_status = .integrated }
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
