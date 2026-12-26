// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-stats.idl:295
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCCertificateStats",
    .name = "RTCCertificateStats",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-stats.idl",
    .source_line = 295,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "RTCStats",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RTCCertificateStats/dictionary-member/base64Certificate/de12bdf639b60fbd584ba077", .name = "base64Certificate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"base64Certificate\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 298, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCCertificateStats/dictionary-member/fingerprint/52db533ab1c2f8c46fc27275", .name = "fingerprint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fingerprint\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 296, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCCertificateStats/dictionary-member/fingerprintAlgorithm/4e742cdb947a0ab167fc977a", .name = "fingerprintAlgorithm", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fingerprintAlgorithm\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 297, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RTCCertificateStats/dictionary-member/issuerCertificateId/1086c41c99ce60c980df6056", .name = "issuerCertificateId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"issuerCertificateId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-stats.idl", .source_line = 299, .structural_status = .integrated }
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
