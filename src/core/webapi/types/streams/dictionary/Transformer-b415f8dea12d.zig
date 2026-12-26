// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:177
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/Transformer",
    .name = "Transformer",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 177,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/Transformer/dictionary-member/cancel/7ded9f2fc9a0677206972300", .name = "cancel", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"cancel\",\"static\":false,\"special\":[],\"type\":\"TransformerCancelCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/TransformerCancelCallback", .kind = .callback, .native_kind = .callback, .idl = "TransformerCancelCallback", .name = "TransformerCancelCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 181, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Transformer/dictionary-member/flush/bc2dcc55b5835ce703ef65e9", .name = "flush", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"flush\",\"static\":false,\"special\":[],\"type\":\"TransformerFlushCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/TransformerFlushCallback", .kind = .callback, .native_kind = .callback, .idl = "TransformerFlushCallback", .name = "TransformerFlushCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 180, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Transformer/dictionary-member/readableType/53f89bce24fa9399158e9e66", .name = "readableType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"readableType\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 182, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Transformer/dictionary-member/start/9d4170aa70c79e2c978f2fa5", .name = "start", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"start\",\"static\":false,\"special\":[],\"type\":\"TransformerStartCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/TransformerStartCallback", .kind = .callback, .native_kind = .callback, .idl = "TransformerStartCallback", .name = "TransformerStartCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 178, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Transformer/dictionary-member/transform/c19172c802e13f7e410ca3a6", .name = "transform", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"TransformerTransformCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/TransformerTransformCallback", .kind = .callback, .native_kind = .callback, .idl = "TransformerTransformCallback", .name = "TransformerTransformCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 179, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Transformer/dictionary-member/writableType/fe5de3e1591979b29e151d07", .name = "writableType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"writableType\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 183, .structural_status = .integrated }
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
