// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:203
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCPeerConnectionStats",
    .name = "RTCPeerConnectionStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 203,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCPeerConnectionStats/dictionary-member/dataChannelsClosed/2e3932fae6ff21cd94403194", .name = "dataChannelsClosed", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataChannelsClosed\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 205, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCPeerConnectionStats/dictionary-member/dataChannelsOpened/b7153073fd106c12a6acee18", .name = "dataChannelsOpened", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataChannelsOpened\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 204, .structural_status = .integrated }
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
