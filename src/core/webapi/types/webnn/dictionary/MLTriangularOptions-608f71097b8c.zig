// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:1092
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLTriangularOptions",
    .name = "MLTriangularOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 1092,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLTriangularOptions/dictionary-member/diagonal/23855d4567859c8d5e64ba8c", .name = "diagonal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"diagonal\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webnn.idl", .source_line = 1094, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLTriangularOptions/dictionary-member/upper/f835063f034f35fa3e540825", .name = "upper", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"upper\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "webnn.idl", .source_line = 1093, .structural_status = .integrated }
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
