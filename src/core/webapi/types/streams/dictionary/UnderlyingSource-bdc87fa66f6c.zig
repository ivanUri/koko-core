// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:47
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/UnderlyingSource",
    .name = "UnderlyingSource",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 47,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/UnderlyingSource/dictionary-member/autoAllocateChunkSize/b7a8c26bf8574e4283e2a407", .name = "autoAllocateChunkSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"autoAllocateChunkSize\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 52, .structural_status = .integrated },
        .{ .id = "dictionary/UnderlyingSource/dictionary-member/cancel/7ded9f2fc9a0677206972300", .name = "cancel", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"cancel\",\"static\":false,\"special\":[],\"type\":\"UnderlyingSourceCancelCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .callback, .native_kind = .callback, .idl = "UnderlyingSourceCancelCallback", .name = "UnderlyingSourceCancelCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 50, .structural_status = .integrated },
        .{ .id = "dictionary/UnderlyingSource/dictionary-member/pull/559052e94c28ca69bdb922c1", .name = "pull", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pull\",\"static\":false,\"special\":[],\"type\":\"UnderlyingSourcePullCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .callback, .native_kind = .callback, .idl = "UnderlyingSourcePullCallback", .name = "UnderlyingSourcePullCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 49, .structural_status = .integrated },
        .{ .id = "dictionary/UnderlyingSource/dictionary-member/start/9d4170aa70c79e2c978f2fa5", .name = "start", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"start\",\"static\":false,\"special\":[],\"type\":\"UnderlyingSourceStartCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .callback, .native_kind = .callback, .idl = "UnderlyingSourceStartCallback", .name = "UnderlyingSourceStartCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 48, .structural_status = .integrated },
        .{ .id = "dictionary/UnderlyingSource/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"ReadableStreamType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "ReadableStreamType", .name = "ReadableStreamType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 51, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
