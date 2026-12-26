// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:165
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCRemoteOutboundRtpStreamStats",
    .name = "RTCRemoteOutboundRtpStreamStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 165,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCSentRtpStreamStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCRemoteOutboundRtpStreamStats/dictionary-member/localId/300faf391c3a9cdd2d9e2d19", .name = "localId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"localId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 166, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRemoteOutboundRtpStreamStats/dictionary-member/remoteTimestamp/2c35f0f758029ecfa646349c", .name = "remoteTimestamp", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"remoteTimestamp\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 167, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRemoteOutboundRtpStreamStats/dictionary-member/reportsSent/5643a48a92265ff5e7c1d0d7", .name = "reportsSent", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reportsSent\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 168, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRemoteOutboundRtpStreamStats/dictionary-member/roundTripTime/e3a0d5f2e5123d22274d836c", .name = "roundTripTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"roundTripTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 169, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRemoteOutboundRtpStreamStats/dictionary-member/roundTripTimeMeasurements/12cf5fc51750ff45c5e958b7", .name = "roundTripTimeMeasurements", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"roundTripTimeMeasurements\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 171, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCRemoteOutboundRtpStreamStats/dictionary-member/totalRoundTripTime/4bed19e2bf3219fa52e1eb1e", .name = "totalRoundTripTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"totalRoundTripTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 170, .structural_status = .integrated }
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
