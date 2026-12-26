// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BluetoothLEScanFilterInit",
    .name = "BluetoothLEScanFilterInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 19,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/BluetoothLEScanFilterInit/dictionary-member/manufacturerData/4a300ec6d336844391ead84b", .name = "manufacturerData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"manufacturerData\",\"static\":false,\"special\":[],\"type\":\"sequence<BluetoothManufacturerDataFilterInit>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/BluetoothManufacturerDataFilterInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BluetoothManufacturerDataFilterInit", .name = "BluetoothManufacturerDataFilterInit", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothLEScanFilterInit/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothLEScanFilterInit/dictionary-member/namePrefix/eea8d8df9829caf231f112ac", .name = "namePrefix", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"namePrefix\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothLEScanFilterInit/dictionary-member/serviceData/c9f98c6e4766f738ed2e6483", .name = "serviceData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"serviceData\",\"static\":false,\"special\":[],\"type\":\"sequence<BluetoothServiceDataFilterInit>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/BluetoothServiceDataFilterInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BluetoothServiceDataFilterInit", .name = "BluetoothServiceDataFilterInit", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BluetoothLEScanFilterInit/dictionary-member/services/03e11d1eb07a367276e99d68", .name = "services", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"services\",\"static\":false,\"special\":[],\"type\":\"sequence<BluetoothServiceUUID>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/typedef/BluetoothServiceUUID", .kind = .typedef, .native_kind = .typedef, .idl = "BluetoothServiceUUID", .name = "BluetoothServiceUUID", .nullable = false, .target = &.{ .id = "union/2dd3d9299e76880a382d9d55", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 20, .structural_status = .integrated }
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
