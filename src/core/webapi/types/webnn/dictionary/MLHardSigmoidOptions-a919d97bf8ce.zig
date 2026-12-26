// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:641
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLHardSigmoidOptions",
    .name = "MLHardSigmoidOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 641,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "MLOperatorOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MLHardSigmoidOptions/dictionary-member/alpha/0f5d1af49ef271db40df23a5", .name = "alpha", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.2", .source_file = "webnn.idl", .source_line = 642, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MLHardSigmoidOptions/dictionary-member/beta/d6946419edb423bc7ede678a", .name = "beta", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"beta\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.5", .source_file = "webnn.idl", .source_line = 643, .structural_status = .integrated }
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
