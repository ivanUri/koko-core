// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:208
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCDataChannelStats",
    .name = "RTCDataChannelStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 208,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCDataChannelStats/dictionary-member/bytesReceived/9c602148c2493cfbefb32dc0", .name = "bytesReceived", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytesReceived\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 216, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelStats/dictionary-member/bytesSent/31065fb11c76e57a8fbb09da", .name = "bytesSent", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytesSent\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 214, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelStats/dictionary-member/dataChannelIdentifier/ef62b231435e2c3477c6c5d0", .name = "dataChannelIdentifier", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataChannelIdentifier\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 211, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelStats/dictionary-member/label/ec85d14b68facc9a28c040f2", .name = "label", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 209, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelStats/dictionary-member/messagesReceived/e14332d296ee0a9e8d005750", .name = "messagesReceived", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"messagesReceived\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 215, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelStats/dictionary-member/messagesSent/98a98144c845d5cff047bff6", .name = "messagesSent", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"messagesSent\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 213, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelStats/dictionary-member/protocol/f59dd2ac1f9f67504167a7d3", .name = "protocol", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 210, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCDataChannelStats/dictionary-member/state/595547a2b332b69c3d86264e", .name = "state", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"RTCDataChannelState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/RTCDataChannelState", .kind = .enum, .native_kind = .enum, .idl = "RTCDataChannelState", .name = "RTCDataChannelState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 212, .structural_status = .integrated }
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
