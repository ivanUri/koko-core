// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-conditional-5.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CSSContainerCondition",
    .name = "CSSContainerCondition",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-conditional-5.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CSSContainerCondition/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional-5.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSContainerCondition/dictionary-member/query/0185812eb3c0d033f76c79f7", .name = "query", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"query\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional-5.idl", .source_line = 8, .structural_status = .integrated }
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
