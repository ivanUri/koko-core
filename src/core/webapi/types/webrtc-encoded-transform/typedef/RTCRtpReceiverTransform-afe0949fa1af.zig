// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/RTCRtpReceiverTransform",
    .name = "RTCRtpReceiverTransform",
    .kind = .typedef,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 7,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/1de5f45c2219007157595c30", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/RTCRtpSFrameDecryptor", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpSFrameDecryptor", .name = "RTCRtpSFrameDecryptor", .nullable = false }, .{ .id = "webref/interface/RTCRtpScriptTransform", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpScriptTransform", .name = "RTCRtpScriptTransform", .nullable = false } } },
    .values = &.{},
    .members = &.{},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .typedef,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
