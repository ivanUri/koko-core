// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/USBDeviceFilter",
    .name = "USBDeviceFilter",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/USBDeviceFilter/dictionary-member/classCode/bcf8fb9a4563765cb7ae4fb7", .name = "classCode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"classCode\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBDeviceFilter/dictionary-member/productId/50df57583e6a481200aa9a31", .name = "productId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"productId\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBDeviceFilter/dictionary-member/protocolCode/718869e7f14d724ad4a8d6e6", .name = "protocolCode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"protocolCode\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBDeviceFilter/dictionary-member/serialNumber/91cfd81779687092b35d02d7", .name = "serialNumber", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"serialNumber\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBDeviceFilter/dictionary-member/subclassCode/a5e230578b889f61ea43532a", .name = "subclassCode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"subclassCode\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBDeviceFilter/dictionary-member/vendorId/97b5f78f6c8ae64b8b791697", .name = "vendorId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"vendorId\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 7, .structural_status = .integrated }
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
