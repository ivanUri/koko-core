// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-parser-api.idl:42
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSParserQualifiedRule",
    .name = "CSSParserQualifiedRule",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-parser-api.idl",
    .source_line = 42,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "CSSParserRule",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CSSParserQualifiedRule/attribute/body/d8d7dfa4bd97fae2ca1bef94", .name = "body", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"body\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CSSParserRule>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSParserRule", .kind = .interface, .native_kind = .reference, .idl = "CSSParserRule", .name = "CSSParserRule", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 45, .structural_status = .integrated },
        structural.Member{ .id = "CSSParserQualifiedRule/attribute/prelude/7af9e300ab092581574b3933", .name = "prelude", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"prelude\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CSSParserValue>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/CSSParserValue", .kind = .interface, .native_kind = .reference, .idl = "CSSParserValue", .name = "CSSParserValue", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 44, .structural_status = .integrated },
        structural.Member{ .id = "CSSParserQualifiedRule/constructor/constructor/18dbe6888281e4bdda46a456", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"sequence<CSSToken>\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"sequence<CSSParserRule>?\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "prelude", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/typedef/CSSToken", .kind = .typedef, .native_kind = .typedef, .idl = "CSSToken", .name = "CSSToken", .nullable = false, .target = &.{ .id = "union/fff8a9808b445819252b390e", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "body", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .id = "webref/interface/CSSParserRule", .kind = .interface, .native_kind = .reference, .idl = "CSSParserRule", .name = "CSSParserRule", .nullable = false } } }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "CSSParserQualifiedRule/dictionary-member/stringifier/0a175323fab97b39034c19e1", .name = "stringifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stringifier\",\"static\":false,\"special\":[\"stringifier\"],\"type\":\"\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-parser-api.idl", .source_line = 46, .structural_status = .integrated }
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
