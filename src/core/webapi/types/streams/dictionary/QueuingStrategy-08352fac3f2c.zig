// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:200
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/QueuingStrategy",
    .name = "QueuingStrategy",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 200,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/QueuingStrategy/dictionary-member/highWaterMark/333ddcc8d0da913fc6c83999", .name = "highWaterMark", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"highWaterMark\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 201, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/QueuingStrategy/dictionary-member/size/49833f612d8124caa34e4e64", .name = "size", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"size\",\"static\":false,\"special\":[],\"type\":\"QueuingStrategySize\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/QueuingStrategySize", .kind = .callback, .native_kind = .callback, .idl = "QueuingStrategySize", .name = "QueuingStrategySize", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 202, .structural_status = .integrated }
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
