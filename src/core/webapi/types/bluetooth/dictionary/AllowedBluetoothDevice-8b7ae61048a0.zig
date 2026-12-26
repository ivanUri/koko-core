// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: bluetooth.idl:58
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AllowedBluetoothDevice",
    .name = "AllowedBluetoothDevice",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "bluetooth.idl",
    .source_line = 58,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AllowedBluetoothDevice/dictionary-member/allowedManufacturerData/4903c3dd2b85706e3687323c", .name = "allowedManufacturerData", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowedManufacturerData\",\"static\":false,\"special\":[],\"type\":\"sequence<unsigned short>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 63, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AllowedBluetoothDevice/dictionary-member/deviceId/183a7675bf0dccf13589381a", .name = "deviceId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"deviceId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 59, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AllowedBluetoothDevice/dictionary-member/mayUseGATT/4f5c46a7ac350a7e0a85e427", .name = "mayUseGATT", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mayUseGATT\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "bluetooth.idl", .source_line = 60, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AllowedBluetoothDevice/operation/required/45106d033e8336e3808914d2", .name = "required", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"required\",\"static\":false,\"special\":[],\"type\":\"\",\"returnType\":\"\",\"arguments\":[{\"type\":\"DOMString or sequence<UUID\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = ">", .type = .{ .id = "external/DOMString or sequence<UUID", .kind = .external, .native_kind = .reference, .idl = "DOMString or sequence<UUID", .name = "DOMString or sequence<UUID", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "bluetooth.idl", .source_line = 62, .structural_status = .integrated }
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
