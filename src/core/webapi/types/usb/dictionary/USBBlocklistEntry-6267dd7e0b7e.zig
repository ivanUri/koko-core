// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:234
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/USBBlocklistEntry",
    .name = "USBBlocklistEntry",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 234,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/USBBlocklistEntry/dictionary-member/bcdDevice/4012257fa6b2bc76016356da", .name = "bcdDevice", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bcdDevice\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 237, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBBlocklistEntry/dictionary-member/idProduct/c2c896c4b43aed2e2896c952", .name = "idProduct", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"idProduct\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 236, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBBlocklistEntry/dictionary-member/idVendor/befce3e4346ad193711a89f3", .name = "idVendor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"idVendor\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 235, .structural_status = .integrated }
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
