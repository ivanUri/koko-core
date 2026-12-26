// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: device-posture.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DevicePosture",
    .name = "DevicePosture",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "device-posture.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "DevicePosture/attribute/onchange/6691fb272de23bff31c272f5", .name = "onchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "device-posture.idl", .source_line = 14, .structural_status = .integrated }, structural.Member{ .id = "DevicePosture/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DevicePostureType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/DevicePostureType", .kind = .@"enum", .native_kind = .@"enum", .idl = "DevicePostureType", .name = "DevicePostureType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "device-posture.idl", .source_line = 13, .structural_status = .integrated } },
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
