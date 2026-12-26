// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: serial.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SerialPortRequestOptions",
    .name = "SerialPortRequestOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "serial.idl",
    .source_line = 24,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SerialPortRequestOptions/dictionary-member/allowedBluetoothServiceClassIds/a6d1b1856ef178ba0597446f", .name = "allowedBluetoothServiceClassIds", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowedBluetoothServiceClassIds\",\"static\":false,\"special\":[],\"type\":\"sequence<BluetoothServiceUUID>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/typedef/BluetoothServiceUUID", .kind = .typedef, .native_kind = .typedef, .idl = "BluetoothServiceUUID", .name = "BluetoothServiceUUID", .nullable = false, .target = &.{ .id = "union/2dd3d9299e76880a382d9d55", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialPortRequestOptions/dictionary-member/filters/abd580074238f4ace4a2dd25", .name = "filters", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"filters\",\"static\":false,\"special\":[],\"type\":\"sequence<SerialPortFilter>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/SerialPortFilter", .kind = .dictionary, .native_kind = .dictionary, .idl = "SerialPortFilter", .name = "SerialPortFilter", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 25, .structural_status = .integrated }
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
