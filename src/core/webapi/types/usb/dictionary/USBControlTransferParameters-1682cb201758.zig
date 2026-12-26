// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:165
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/USBControlTransferParameters",
    .name = "USBControlTransferParameters",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 165,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/USBControlTransferParameters/dictionary-member/index/1e7d96b38445a2353946e5f9", .name = "index", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"index\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 170, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBControlTransferParameters/dictionary-member/recipient/a5c99df179c2ee99f5b102c4", .name = "recipient", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"recipient\",\"static\":false,\"special\":[],\"type\":\"USBRecipient\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/USBRecipient", .kind = .enum, .native_kind = .enum, .idl = "USBRecipient", .name = "USBRecipient", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 167, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBControlTransferParameters/dictionary-member/request/19fe33a00dfe1802c32aaea6", .name = "request", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"request\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 168, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBControlTransferParameters/dictionary-member/requestType/c963d9bdd7ae55eb5c2410fa", .name = "requestType", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requestType\",\"static\":false,\"special\":[],\"type\":\"USBRequestType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/USBRequestType", .kind = .enum, .native_kind = .enum, .idl = "USBRequestType", .name = "USBRequestType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 166, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/USBControlTransferParameters/dictionary-member/value/b3c4014fee55989a2a71ad45", .name = "value", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 169, .structural_status = .integrated }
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
