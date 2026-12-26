// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:134
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/UnderlyingSink",
    .name = "UnderlyingSink",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 134,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/UnderlyingSink/dictionary-member/abort/b98cd913495a75cf8bff936e", .name = "abort", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"abort\",\"static\":false,\"special\":[],\"type\":\"UnderlyingSinkAbortCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/UnderlyingSinkAbortCallback", .kind = .callback, .native_kind = .callback, .idl = "UnderlyingSinkAbortCallback", .name = "UnderlyingSinkAbortCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 138, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UnderlyingSink/dictionary-member/close/832741987160f32c7ef7dfe6", .name = "close", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"close\",\"static\":false,\"special\":[],\"type\":\"UnderlyingSinkCloseCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/UnderlyingSinkCloseCallback", .kind = .callback, .native_kind = .callback, .idl = "UnderlyingSinkCloseCallback", .name = "UnderlyingSinkCloseCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 137, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UnderlyingSink/dictionary-member/start/9d4170aa70c79e2c978f2fa5", .name = "start", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"start\",\"static\":false,\"special\":[],\"type\":\"UnderlyingSinkStartCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/UnderlyingSinkStartCallback", .kind = .callback, .native_kind = .callback, .idl = "UnderlyingSinkStartCallback", .name = "UnderlyingSinkStartCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 135, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UnderlyingSink/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 139, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/UnderlyingSink/dictionary-member/write/ce68d333671dd3b1ba8d82c6", .name = "write", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"write\",\"static\":false,\"special\":[],\"type\":\"UnderlyingSinkWriteCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/UnderlyingSinkWriteCallback", .kind = .callback, .native_kind = .callback, .idl = "UnderlyingSinkWriteCallback", .name = "UnderlyingSinkWriteCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 136, .structural_status = .integrated }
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
