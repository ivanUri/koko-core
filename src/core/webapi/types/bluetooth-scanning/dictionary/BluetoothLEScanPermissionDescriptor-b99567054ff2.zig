// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth-scanning.idl:57
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BluetoothLEScanPermissionDescriptor",
    .name = "BluetoothLEScanPermissionDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "bluetooth-scanning.idl",
    .source_line = 57,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "PermissionDescriptor",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/BluetoothLEScanPermissionDescriptor/dictionary-member/acceptAllAdvertisements/68ac1bb50e5f1bcc63565dc2", .name = "acceptAllAdvertisements", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"acceptAllAdvertisements\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "bluetooth-scanning.idl", .source_line = 61, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothLEScanPermissionDescriptor/dictionary-member/filters/abd580074238f4ace4a2dd25", .name = "filters", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"filters\",\"static\":false,\"special\":[],\"type\":\"sequence<BluetoothLEScanFilterInit>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/BluetoothLEScanFilterInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BluetoothLEScanFilterInit", .name = "BluetoothLEScanFilterInit", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothLEScanPermissionDescriptor/dictionary-member/keepRepeatedDevices/b866dc86a0b99f6838470149", .name = "keepRepeatedDevices", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"keepRepeatedDevices\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "bluetooth-scanning.idl", .source_line = 60, .structural_status = .integrated }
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
