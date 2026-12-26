// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:30
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCCodecStats",
    .name = "RTCCodecStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 30,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCCodecStats/dictionary-member/channels/f039db3b5e33e0fd2726ff2c", .name = "channels", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"channels\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCCodecStats/dictionary-member/clockRate/5ec2819eafa6320b31ea1a6e", .name = "clockRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"clockRate\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 34, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCCodecStats/dictionary-member/mimeType/0585871cda51d1ef21fb73cb", .name = "mimeType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mimeType\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCCodecStats/dictionary-member/payloadType/8999ba629bc9733cadd34a52", .name = "payloadType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"payloadType\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCCodecStats/dictionary-member/sdpFmtpLine/e25823ebdb8cbe4cb5425cac", .name = "sdpFmtpLine", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"sdpFmtpLine\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCCodecStats/dictionary-member/transportId/9cab770b5733030bc0100aff", .name = "transportId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transportId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 32, .structural_status = .integrated }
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
