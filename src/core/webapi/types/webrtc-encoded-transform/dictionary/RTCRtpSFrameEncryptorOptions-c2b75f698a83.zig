// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RTCRtpSFrameEncryptorOptions",
    .name = "RTCRtpSFrameEncryptorOptions",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 39,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "SFrameTransformOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/RTCRtpSFrameEncryptorOptions/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"SFrameType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SFrameType", .kind = .@"enum", .native_kind = .@"enum", .idl = "SFrameType", .name = "SFrameType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"per-frame\"", .source_file = "webrtc-encoded-transform.idl", .source_line = 40, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
