// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: serial.idl:29
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SerialPortFilter",
    .name = "SerialPortFilter",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "serial.idl",
    .source_line = 29,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SerialPortFilter/dictionary-member/bluetoothServiceClassId/0eeb7b4dc9c802edcf08325d", .name = "bluetoothServiceClassId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bluetoothServiceClassId\",\"static\":false,\"special\":[],\"type\":\"BluetoothServiceUUID\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/BluetoothServiceUUID", .kind = .typedef, .native_kind = .typedef, .idl = "BluetoothServiceUUID", .name = "BluetoothServiceUUID", .nullable = false, .target = &.{ .id = "union/2dd3d9299e76880a382d9d55", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialPortFilter/dictionary-member/usbProductId/0785c69aa0e2c095cc889c0e", .name = "usbProductId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usbProductId\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SerialPortFilter/dictionary-member/usbVendorId/222fd873dc98a724a3621af1", .name = "usbVendorId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usbVendorId\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "serial.idl", .source_line = 30, .structural_status = .integrated }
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
