// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:537
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCDataChannelInit",
    .name = "RTCDataChannelInit",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 537,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCDataChannelInit/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 543, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelInit/dictionary-member/maxPacketLifeTime/ff0d748a278258cc333f179e", .name = "maxPacketLifeTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxPacketLifeTime\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 539, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelInit/dictionary-member/maxRetransmits/01c68fb46f951e0f9969a1c0", .name = "maxRetransmits", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxRetransmits\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 540, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelInit/dictionary-member/negotiated/af04276704ede88992a342de", .name = "negotiated", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"negotiated\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webrtc.idl", .source_line = 542, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelInit/dictionary-member/ordered/d1abe68f30d1ff8817cc5d52", .name = "ordered", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ordered\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "webrtc.idl", .source_line = 538, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelInit/dictionary-member/priority/ce5356267124fe4c81e50c52", .name = "priority", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"priority\",\"static\":false,\"special\":[],\"type\":\"RTCPriorityType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RTCPriorityType", .kind = .enum, .native_kind = .enum, .idl = "RTCPriorityType", .name = "RTCPriorityType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"low\"", .source_file = "webrtc-priority.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelInit/dictionary-member/protocol/f59dd2ac1f9f67504167a7d3", .name = "protocol", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "webrtc.idl", .source_line = 541, .structural_status = .integrated }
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
