// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:65
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BluetoothPermissionStorage",
    .name = "BluetoothPermissionStorage",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 65,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/BluetoothPermissionStorage/dictionary-member/allowedDevices/6a764f246f1f0d8e1c5fb2cd", .name = "allowedDevices", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowedDevices\",\"static\":false,\"special\":[],\"type\":\"sequence<AllowedBluetoothDevice>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/AllowedBluetoothDevice", .kind = .dictionary, .native_kind = .dictionary, .idl = "AllowedBluetoothDevice", .name = "AllowedBluetoothDevice", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 66, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
