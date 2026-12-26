// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:590
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCStatsReport",
    .name = "RTCStatsReport",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 590,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "RTCStatsReport/maplike/anonymous/e03a6be1254ef3344c724e7f", .name = "maplike", .kind = .maplike, .signature = "{\"kind\":\"maplike\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"DOMString,object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/DOMString,object", .kind = .external, .native_kind = .reference, .idl = "DOMString,object", .name = "DOMString,object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 591, .structural_status = .integrated }},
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
