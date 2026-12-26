// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:256
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/USBPermissionResult",
    .name = "USBPermissionResult",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 256,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "PermissionStatus",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "USBPermissionResult/attribute/devices/d5a513564f89ebbab83e8abe", .name = "devices", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"devices\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<USBDevice>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{.{ .id = "webref/interface/USBDevice", .kind = .interface, .native_kind = .reference, .idl = "USBDevice", .name = "USBDevice", .nullable = false }} }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 257, .structural_status = .integrated }},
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
