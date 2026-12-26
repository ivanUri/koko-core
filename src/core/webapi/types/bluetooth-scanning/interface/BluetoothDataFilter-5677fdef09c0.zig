// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth-scanning.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BluetoothDataFilter",
    .name = "BluetoothDataFilter",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "bluetooth-scanning.idl",
    .source_line = 18,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BluetoothDataFilter/attribute/dataPrefix/2be3abed016792b28be02d9c", .name = "dataPrefix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"dataPrefix\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothDataFilter/attribute/mask/ca7c9196ec6140fc7ee5daee", .name = "mask", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"mask\",\"static\":false,\"special\":[],\"type\":\"ArrayBuffer\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/ArrayBuffer", .kind = .builtin, .native_kind = .reference, .idl = "ArrayBuffer", .name = "ArrayBuffer", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "BluetoothDataFilter/constructor/constructor/f2055deebf4c1ae784c7a576", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"BluetoothDataFilterInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "init", .type = .{ .id = "webref/dictionary/BluetoothDataFilterInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "BluetoothDataFilterInit", .name = "BluetoothDataFilterInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "bluetooth-scanning.idl", .source_line = 19, .structural_status = .integrated }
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
