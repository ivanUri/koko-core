// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:27
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RequestDeviceOptions",
    .name = "RequestDeviceOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 27,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RequestDeviceOptions/dictionary-member/acceptAllDevices/9d0b7b0d8deb8f2e270b3c6a", .name = "acceptAllDevices", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"acceptAllDevices\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "bluetooth.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RequestDeviceOptions/dictionary-member/exclusionFilters/d0a539f8c24043f835f1e41c", .name = "exclusionFilters", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"exclusionFilters\",\"static\":false,\"special\":[],\"type\":\"sequence<BluetoothLEScanFilterInit>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/BluetoothLEScanFilterInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BluetoothLEScanFilterInit", .name = "BluetoothLEScanFilterInit", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RequestDeviceOptions/dictionary-member/filters/abd580074238f4ace4a2dd25", .name = "filters", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"filters\",\"static\":false,\"special\":[],\"type\":\"sequence<BluetoothLEScanFilterInit>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/BluetoothLEScanFilterInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BluetoothLEScanFilterInit", .name = "BluetoothLEScanFilterInit", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RequestDeviceOptions/dictionary-member/optionalManufacturerData/58272747d216c1aa7eb671a2", .name = "optionalManufacturerData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"optionalManufacturerData\",\"static\":false,\"special\":[],\"type\":\"sequence<unsigned short>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "bluetooth.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RequestDeviceOptions/dictionary-member/optionalServices/58159eefc3edf244bf722b8c", .name = "optionalServices", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"optionalServices\",\"static\":false,\"special\":[],\"type\":\"sequence<BluetoothServiceUUID>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/typedef/BluetoothServiceUUID", .kind = .typedef, .native_kind = .typedef, .idl = "BluetoothServiceUUID", .name = "BluetoothServiceUUID", .nullable = false, .target = &.{ .id = "union/2dd3d9299e76880a382d9d55", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "bluetooth.idl", .source_line = 30, .structural_status = .integrated }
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
