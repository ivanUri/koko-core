// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-streams.idl:187
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/InputDeviceInfo",
    .name = "InputDeviceInfo",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "mediacapture-streams.idl",
    .source_line = 187,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = true,
    .inheritance = "MediaDeviceInfo",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "InputDeviceInfo/operation/getCapabilities/503042fed5a3a2a3e8f043b6", .name = "getCapabilities", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getCapabilities\",\"static\":false,\"special\":[],\"type\":\"MediaTrackCapabilities\",\"returnType\":\"MediaTrackCapabilities\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MediaTrackCapabilities", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaTrackCapabilities", .name = "MediaTrackCapabilities", .nullable = false }, .return_type = .{ .id = "webref/dictionary/MediaTrackCapabilities", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaTrackCapabilities", .name = "MediaTrackCapabilities", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 188, .structural_status = .integrated }},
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
