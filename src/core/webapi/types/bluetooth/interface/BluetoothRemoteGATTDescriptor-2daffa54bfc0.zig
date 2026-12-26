// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:206
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BluetoothRemoteGATTDescriptor",
    .name = "BluetoothRemoteGATTDescriptor",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 206,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BluetoothRemoteGATTDescriptor/attribute/characteristic/6179a764f1f173d076574ef1", .name = "characteristic", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"characteristic\",\"static\":false,\"special\":[],\"type\":\"BluetoothRemoteGATTCharacteristic\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/BluetoothRemoteGATTCharacteristic", .kind = .interface, .native_kind = .reference, .idl = "BluetoothRemoteGATTCharacteristic", .name = "BluetoothRemoteGATTCharacteristic", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 207, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothRemoteGATTDescriptor/attribute/uuid/855cc6510336fc7f16e62d25", .name = "uuid", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"uuid\",\"static\":false,\"special\":[],\"type\":\"UUID\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/UUID", .kind = .typedef, .native_kind = .typedef, .idl = "UUID", .name = "UUID", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 209, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothRemoteGATTDescriptor/attribute/value/979f5a2a306dc8e8a6b00afa", .name = "value", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"DataView?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DataView", .kind = .builtin, .native_kind = .reference, .idl = "DataView", .name = "DataView", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 210, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothRemoteGATTDescriptor/operation/readValue/4e2c0a028d15557dc43230d0", .name = "readValue", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"readValue\",\"static\":false,\"special\":[],\"type\":\"Promise<DataView>\",\"returnType\":\"Promise<DataView>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/DataView", .kind = .builtin, .native_kind = .reference, .idl = "DataView", .name = "DataView", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/DataView", .kind = .builtin, .native_kind = .reference, .idl = "DataView", .name = "DataView", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 211, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothRemoteGATTDescriptor/operation/writeValue/4a9ea9c1a943a1eefb6eaee0", .name = "writeValue", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"writeValue\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"BufferSource\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "value", .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "bluetooth.idl", .source_line = 212, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
