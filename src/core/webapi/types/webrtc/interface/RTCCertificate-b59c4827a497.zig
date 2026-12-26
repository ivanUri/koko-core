// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:262
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCCertificate",
    .name = "RTCCertificate",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 262,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCCertificate/attribute/expires/c6b44abc35d220f2f164b617", .name = "expires", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"expires\",\"static\":false,\"special\":[],\"type\":\"EpochTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EpochTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "EpochTimeStamp", .name = "EpochTimeStamp", .nullable = false, .target = &.{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 263, .structural_status = .integrated },
        structural.Member{ .id = "RTCCertificate/operation/getFingerprints/ee53b1e1ca08ae6413f0eb3c", .name = "getFingerprints", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getFingerprints\",\"static\":false,\"special\":[],\"type\":\"sequence<RTCDtlsFingerprint>\",\"returnType\":\"sequence<RTCDtlsFingerprint>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/RTCDtlsFingerprint", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCDtlsFingerprint", .name = "RTCDtlsFingerprint", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/RTCDtlsFingerprint", .kind = .dictionary, .native_kind = .dictionary, .idl = "RTCDtlsFingerprint", .name = "RTCDtlsFingerprint", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 264, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
