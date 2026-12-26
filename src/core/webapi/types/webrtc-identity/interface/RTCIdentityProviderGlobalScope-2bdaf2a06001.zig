// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-identity.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCIdentityProviderGlobalScope",
    .name = "RTCIdentityProviderGlobalScope",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc-identity.idl",
    .source_line = 7,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{"RTCIdentityProvider"},
    .secure_context = false,
    .inheritance = "WorkerGlobalScope",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "RTCIdentityProviderGlobalScope/attribute/rtcIdentityProvider/16ba5ce5f9a1d47e8a20533d", .name = "rtcIdentityProvider", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rtcIdentityProvider\",\"static\":false,\"special\":[],\"type\":\"RTCIdentityProviderRegistrar\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/RTCIdentityProviderRegistrar", .kind = .interface, .native_kind = .reference, .idl = "RTCIdentityProviderRegistrar", .name = "RTCIdentityProviderRegistrar", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-identity.idl", .source_line = 8, .structural_status = .integrated }},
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
