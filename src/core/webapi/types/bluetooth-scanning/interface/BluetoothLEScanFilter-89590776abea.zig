// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth-scanning.idl:37
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BluetoothLEScanFilter",
    .name = "BluetoothLEScanFilter",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "bluetooth-scanning.idl",
    .source_line = 37,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BluetoothLEScanFilter/attribute/manufacturerData/41d16e840dc13acadc21f40a", .name = "manufacturerData", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"manufacturerData\",\"static\":false,\"special\":[],\"type\":\"BluetoothManufacturerDataFilter\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/BluetoothManufacturerDataFilter", .kind = .interface, .native_kind = .reference, .idl = "BluetoothManufacturerDataFilter", .name = "BluetoothManufacturerDataFilter", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 42, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScanFilter/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScanFilter/attribute/namePrefix/27ba1b6c4eee9d2ee36371d9", .name = "namePrefix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"namePrefix\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScanFilter/attribute/serviceData/cc777902373d2b599480ff04", .name = "serviceData", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"serviceData\",\"static\":false,\"special\":[],\"type\":\"BluetoothServiceDataFilter\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/BluetoothServiceDataFilter", .kind = .interface, .native_kind = .reference, .idl = "BluetoothServiceDataFilter", .name = "BluetoothServiceDataFilter", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 43, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScanFilter/attribute/services/a413e9a7b7830b5d7a614539", .name = "services", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"services\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<UUID>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/typedef/UUID", .kind = .typedef, .native_kind = .typedef, .idl = "UUID", .name = "UUID", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothLEScanFilter/constructor/constructor/9d0d7a27341df065009b083b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"BluetoothLEScanFilterInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/BluetoothLEScanFilterInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BluetoothLEScanFilterInit", .name = "BluetoothLEScanFilterInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 38, .structural_status = .integrated }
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
