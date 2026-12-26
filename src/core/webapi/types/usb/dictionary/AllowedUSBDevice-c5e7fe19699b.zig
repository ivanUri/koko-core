// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:245
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AllowedUSBDevice",
    .name = "AllowedUSBDevice",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 245,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/AllowedUSBDevice/dictionary-member/productId/50df57583e6a481200aa9a31", .name = "productId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"productId\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 247, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AllowedUSBDevice/dictionary-member/serialNumber/91cfd81779687092b35d02d7", .name = "serialNumber", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"serialNumber\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 248, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/AllowedUSBDevice/dictionary-member/vendorId/97b5f78f6c8ae64b8b791697", .name = "vendorId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"vendorId\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 246, .structural_status = .integrated }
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
