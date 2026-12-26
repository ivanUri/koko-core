// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:70
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BluetoothPermissionResult",
    .name = "BluetoothPermissionResult",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 70,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "PermissionStatus",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "BluetoothPermissionResult/attribute/devices/d5a513564f89ebbab83e8abe", .name = "devices", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"devices\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<BluetoothDevice>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "BluetoothDevice", .name = "BluetoothDevice", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 71, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
