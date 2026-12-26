// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations.idl:146
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/GetAnimationsOptions",
    .name = "GetAnimationsOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-animations.idl",
    .source_line = 146,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/GetAnimationsOptions/dictionary-member/pseudoElement/09770a3b1613c4090d688bd7", .name = "pseudoElement", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pseudoElement\",\"static\":false,\"special\":[],\"type\":\"CSSOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "web-animations.idl", .source_line = 148, .structural_status = .integrated },
        .{ .id = "dictionary/GetAnimationsOptions/dictionary-member/subtree/65c96fc6c07b724283caa31b", .name = "subtree", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"subtree\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "web-animations.idl", .source_line = 147, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
