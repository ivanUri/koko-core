// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-parser-api.idl:32
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSParserAtRule",
    .name = "CSSParserAtRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-parser-api.idl",
    .source_line = 32,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSParserRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSParserAtRule/attribute/body/d8d7dfa4bd97fae2ca1bef94", .name = "body", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"body\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CSSParserRule>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = true, .children = &.{ .{ .id = "webref/interface/CSSParserRule", .kind = .interface, .native_kind = .reference, .idl = "CSSParserRule", .name = "CSSParserRule", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "CSSParserAtRule/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "CSSParserAtRule/attribute/prelude/7af9e300ab092581574b3933", .name = "prelude", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"prelude\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CSSParserValue>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSParserValue", .kind = .interface, .native_kind = .reference, .idl = "CSSParserValue", .name = "CSSParserValue", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "CSSParserAtRule/constructor/constructor/094921e207ee05aaadf27ceb", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"sequence<CSSToken>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"sequence<CSSParserRule>?\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "prelude", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/typedef/CSSToken", .kind = .typedef, .native_kind = .typedef, .idl = "CSSToken", .name = "CSSToken", .nullable = false, .target = &.{ .id = "union/fff8a9808b445819252b390e", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "body", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .id = "webref/interface/CSSParserRule", .kind = .interface, .native_kind = .reference, .idl = "CSSParserRule", .name = "CSSParserRule", .nullable = false } } }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "CSSParserAtRule/dictionary-member/stringifier/0a175323fab97b39034c19e1", .name = "stringifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 38, .structural_status = .integrated }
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
