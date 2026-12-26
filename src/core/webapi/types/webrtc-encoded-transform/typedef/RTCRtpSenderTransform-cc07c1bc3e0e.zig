// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/typedef/RTCRtpSenderTransform",
    .name = "RTCRtpSenderTransform",
    .kind = .typedef,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .id = "union/6a7dfa4157d921002d9a168f", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/interface/RTCRtpSFrameEncryptor", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpSFrameEncryptor", .name = "RTCRtpSFrameEncryptor", .nullable = false }, .{ .id = "webref/interface/RTCRtpScriptTransform", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpScriptTransform", .name = "RTCRtpScriptTransform", .nullable = false } } },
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
