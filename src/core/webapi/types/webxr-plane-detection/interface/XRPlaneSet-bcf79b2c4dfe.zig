// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-plane-detection.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRPlaneSet",
    .name = "XRPlaneSet",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-plane-detection.idl",
    .source_line = 22,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "XRPlaneSet/setlike/anonymous/71edd66b8fa5c1be82c31cc0", .name = "setlike", .kind = .setlike, .signature = "{\"kind\":\"setlike\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"XRPlane\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRPlane", .kind = .interface, .native_kind = .reference, .idl = "XRPlane", .name = "XRPlane", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-plane-detection.idl", .source_line = 23, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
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
