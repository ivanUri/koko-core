// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:80
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CSSNumericType",
    .name = "CSSNumericType",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 80,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CSSNumericType/dictionary-member/angle/9e1e676a4cec658faaf8ab4a", .name = "angle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"angle\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSNumericType/dictionary-member/flex/def4d788b42f72679c66b760", .name = "flex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"flex\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 86, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSNumericType/dictionary-member/frequency/4a51e7a7162031a2c59c3718", .name = "frequency", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frequency\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 84, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSNumericType/dictionary-member/length/4a776683b7c5d03734db0c1d", .name = "length", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 81, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSNumericType/dictionary-member/percent/3f2edb94ca14284884e0e7aa", .name = "percent", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"percent\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 87, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSNumericType/dictionary-member/percentHint/45c565fac49cc6a0decb459e", .name = "percentHint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"percentHint\",\"static\":false,\"special\":[],\"type\":\"CSSNumericBaseType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CSSNumericBaseType", .kind = .enum, .native_kind = .enum, .idl = "CSSNumericBaseType", .name = "CSSNumericBaseType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 88, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSNumericType/dictionary-member/resolution/290983b87edffa18bf7f0f7b", .name = "resolution", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"resolution\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CSSNumericType/dictionary-member/time/630d8ecc18ef0cf61f1796eb", .name = "time", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"time\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 83, .structural_status = .integrated }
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
