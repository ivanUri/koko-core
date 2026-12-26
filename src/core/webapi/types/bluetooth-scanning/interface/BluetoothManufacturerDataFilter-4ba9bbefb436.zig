// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth-scanning.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BluetoothManufacturerDataFilter",
    .name = "BluetoothManufacturerDataFilter",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "bluetooth-scanning.idl",
    .source_line = 25,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BluetoothManufacturerDataFilter/constructor/constructor/15349efd6f20d08a62d81177", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"object\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothManufacturerDataFilter/maplike/anonymous/e03a6be1254ef3344c724e7f", .name = "maplike", .kind = .maplike, .signature = "{\"kind\":\"maplike\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"unsigned short,BluetoothDataFilter\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/unsigned short,BluetoothDataFilter", .kind = .external, .native_kind = .reference, .idl = "unsigned short,BluetoothDataFilter", .name = "unsigned short,BluetoothDataFilter", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 27, .structural_status = .integrated }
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
