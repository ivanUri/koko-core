// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:183
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCTransformEvent",
    .name = "RTCTransformEvent",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 183,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{"DedicatedWorker"},
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "RTCTransformEvent/attribute/transformer/46ed4d4b23771be9d08f6c8e", .name = "transformer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transformer\",\"static\":false,\"special\":[],\"type\":\"RTCRtpScriptTransformer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCRtpScriptTransformer", .kind = .interface, .native_kind = .reference, .idl = "RTCRtpScriptTransformer", .name = "RTCRtpScriptTransformer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 184, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
