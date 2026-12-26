// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-lighting-estimation.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRLightProbe",
    .name = "XRLightProbe",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-lighting-estimation.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRLightProbe/attribute/onreflectionchange/949c581d5e9a2fb71611f495", .name = "onreflectionchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onreflectionchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-lighting-estimation.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "XRLightProbe/attribute/probeSpace/14e863f37b3a4a4888b6cc95", .name = "probeSpace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"probeSpace\",\"static\":false,\"special\":[],\"type\":\"XRSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRSpace", .kind = .interface, .native_kind = .reference, .idl = "XRSpace", .name = "XRSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-lighting-estimation.idl", .source_line = 8, .structural_status = .integrated }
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
