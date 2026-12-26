// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-streams.idl:217
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ConstrainDoubleRange",
    .name = "ConstrainDoubleRange",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "mediacapture-streams.idl",
    .source_line = 217,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "DoubleRange",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ConstrainDoubleRange/dictionary-member/exact/24e3f95e61fa203056957b1c", .name = "exact", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"exact\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 218, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ConstrainDoubleRange/dictionary-member/ideal/d903a974c6fec8b0534981a7", .name = "ideal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ideal\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 219, .structural_status = .integrated }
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
