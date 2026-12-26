// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCReceivedRtpStreamStats",
    .name = "RTCReceivedRtpStreamStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 39,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCRtpStreamStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCReceivedRtpStreamStats/dictionary-member/jitter/05c62eafe54db230bacda105", .name = "jitter", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"jitter\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCReceivedRtpStreamStats/dictionary-member/packetsLost/c034d78b28207418243d739f", .name = "packetsLost", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"packetsLost\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 45, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCReceivedRtpStreamStats/dictionary-member/packetsReceived/dec2f595b92b7a57521a69e0", .name = "packetsReceived", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"packetsReceived\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCReceivedRtpStreamStats/dictionary-member/packetsReceivedWithCe/c73c543ae47bd12711951763", .name = "packetsReceivedWithCe", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"packetsReceivedWithCe\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCReceivedRtpStreamStats/dictionary-member/packetsReceivedWithEct1/dc2aca69fc8ff1449e86a4dc", .name = "packetsReceivedWithEct1", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"packetsReceivedWithEct1\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCReceivedRtpStreamStats/dictionary-member/packetsReportedAsLost/67ccc5bc2527943aee567d8d", .name = "packetsReportedAsLost", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"packetsReportedAsLost\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCReceivedRtpStreamStats/dictionary-member/packetsReportedAsLostButRecovered/d27831a2acf157256aacf1cd", .name = "packetsReportedAsLostButRecovered", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"packetsReportedAsLostButRecovered\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 44, .structural_status = .integrated }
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
