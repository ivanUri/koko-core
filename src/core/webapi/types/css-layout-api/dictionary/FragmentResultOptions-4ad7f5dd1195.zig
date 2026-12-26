// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:126
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FragmentResultOptions",
    .name = "FragmentResultOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 126,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/FragmentResultOptions/dictionary-member/autoBlockSize/f405c02e06b2bebad169d638", .name = "autoBlockSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"autoBlockSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "css-layout-api.idl", .source_line = 129, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FragmentResultOptions/dictionary-member/blockSize/fa32d52b11dc862bac68f7e8", .name = "blockSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"blockSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "css-layout-api.idl", .source_line = 128, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FragmentResultOptions/dictionary-member/breakToken/b5422d93ffae36d86959645e", .name = "breakToken", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"breakToken\",\"static\":false,\"special\":[],\"type\":\"BreakTokenOptions\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/BreakTokenOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "BreakTokenOptions", .name = "BreakTokenOptions", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "css-layout-api.idl", .source_line = 132, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FragmentResultOptions/dictionary-member/childFragments/12beaddef87fd4b9a50cec68", .name = "childFragments", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"childFragments\",\"static\":false,\"special\":[],\"type\":\"sequence<LayoutFragment>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/LayoutFragment", .kind = .interface, .native_kind = .reference, .idl = "LayoutFragment", .name = "LayoutFragment", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "css-layout-api.idl", .source_line = 130, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FragmentResultOptions/dictionary-member/data/0a0aefb5e60282c9eb003100", .name = "data", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "css-layout-api.idl", .source_line = 131, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FragmentResultOptions/dictionary-member/inlineSize/aebce999082e6ac8ac917004", .name = "inlineSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inlineSize\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "css-layout-api.idl", .source_line = 127, .structural_status = .integrated }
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
