// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs-opus-codec-registration.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/OpusEncoderConfig",
    .name = "OpusEncoderConfig",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs-opus-codec-registration.idl",
    .source_line = 10,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/OpusEncoderConfig/dictionary-member/application/8d2854fc200d246fae9048b7", .name = "application", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"application\",\"static\":false,\"special\":[],\"type\":\"OpusApplication\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/OpusApplication", .kind = .enum, .native_kind = .enum, .idl = "OpusApplication", .name = "OpusApplication", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"audio\"", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OpusEncoderConfig/dictionary-member/complexity/1d4bb1097cd0c9ce5784ecb3", .name = "complexity", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"complexity\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OpusEncoderConfig/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"OpusBitstreamFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/OpusBitstreamFormat", .kind = .enum, .native_kind = .enum, .idl = "OpusBitstreamFormat", .name = "OpusBitstreamFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"opus\"", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OpusEncoderConfig/dictionary-member/frameDuration/e0fe0e3090520015d9cd7a22", .name = "frameDuration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frameDuration\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "20000", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OpusEncoderConfig/dictionary-member/packetlossperc/3220ece589ae59af323dc00d", .name = "packetlossperc", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"packetlossperc\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OpusEncoderConfig/dictionary-member/signal/bbb61b1e5f6dec914f223e3a", .name = "signal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"OpusSignal\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/OpusSignal", .kind = .enum, .native_kind = .enum, .idl = "OpusSignal", .name = "OpusSignal", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"auto\"", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OpusEncoderConfig/dictionary-member/usedtx/75eac33b47c5b66b84bde556", .name = "usedtx", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usedtx\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/OpusEncoderConfig/dictionary-member/useinbandfec/1c205676aceb47c956422157", .name = "useinbandfec", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"useinbandfec\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webcodecs-opus-codec-registration.idl", .source_line = 17, .structural_status = .integrated }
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
