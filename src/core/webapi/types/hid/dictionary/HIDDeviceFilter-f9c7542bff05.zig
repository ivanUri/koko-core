// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: hid.idl:29
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HIDDeviceFilter",
    .name = "HIDDeviceFilter",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "hid.idl",
    .source_line = 29,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HIDDeviceFilter/dictionary-member/productId/50df57583e6a481200aa9a31", .name = "productId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"productId\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDDeviceFilter/dictionary-member/usage/7d441eb4e981ff1b915c2dcc", .name = "usage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usage\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 33, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDDeviceFilter/dictionary-member/usagePage/49678abc4f53f14a12fa6fc1", .name = "usagePage", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usagePage\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 32, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HIDDeviceFilter/dictionary-member/vendorId/97b5f78f6c8ae64b8b791697", .name = "vendorId", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"vendorId\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "hid.idl", .source_line = 30, .structural_status = .integrated }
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
