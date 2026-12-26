// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:535
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLGemmOptions",
    .name = "MLGemmOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 535,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLGemmOptions/dictionary-member/alpha/0f5d1af49ef271db40df23a5", .name = "alpha", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1.0", .source_file = "webnn.idl", .source_line = 537, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLGemmOptions/dictionary-member/aTranspose/fcb2dd1ff0569f4d46e8be76", .name = "aTranspose", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"aTranspose\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webnn.idl", .source_line = 539, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLGemmOptions/dictionary-member/beta/d6946419edb423bc7ede678a", .name = "beta", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"beta\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1.0", .source_file = "webnn.idl", .source_line = 538, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLGemmOptions/dictionary-member/bTranspose/156b1b4c6672f7f96d4a2535", .name = "bTranspose", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bTranspose\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webnn.idl", .source_line = 540, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLGemmOptions/dictionary-member/c/30ebc96c634bd261adff1d5c", .name = "c", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"c\",\"static\":false,\"special\":[],\"type\":\"MLOperand\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MLOperand", .kind = .interface, .native_kind = .reference, .idl = "MLOperand", .name = "MLOperand", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webnn.idl", .source_line = 536, .structural_status = .integrated }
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
