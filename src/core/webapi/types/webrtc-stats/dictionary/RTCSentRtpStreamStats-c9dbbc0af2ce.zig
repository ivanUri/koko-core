// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:117
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCSentRtpStreamStats",
    .name = "RTCSentRtpStreamStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 117,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCRtpStreamStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCSentRtpStreamStats/dictionary-member/bytesSent/31065fb11c76e57a8fbb09da", .name = "bytesSent", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bytesSent\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 119, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCSentRtpStreamStats/dictionary-member/packetsSent/393ed8b221ced8be795af1a5", .name = "packetsSent", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"packetsSent\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 118, .structural_status = .integrated }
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
