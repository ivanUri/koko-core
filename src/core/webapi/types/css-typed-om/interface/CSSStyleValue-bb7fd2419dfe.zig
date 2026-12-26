// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSStyleValue",
    .name = "CSSStyleValue",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSStyleValue/dictionary-member/stringifier/0a175323fab97b39034c19e1", .name = "stringifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "CSSStyleValue/operation/parse/fbce26360f0c3828648c57be", .name = "parse", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"parse\",\"static\":true,\"special\":[],\"type\":\"CSSStyleValue\",\"returnType\":\"CSSStyleValue\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false }, .return_type = .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false }, .arguments = &.{ .{ .name = "property", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "cssText", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "CSSStyleValue/operation/parseAll/f34e1c4bdcd0544a89300bce", .name = "parseAll", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"parseAll\",\"static\":true,\"special\":[],\"type\":\"sequence<CSSStyleValue>\",\"returnType\":\"sequence<CSSStyleValue>\",\"arguments\":[{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"USVString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSStyleValue", .kind = .interface, .native_kind = .reference, .idl = "CSSStyleValue", .name = "CSSStyleValue", .nullable = false } } }, .arguments = &.{ .{ .name = "property", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "cssText", .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 10, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
