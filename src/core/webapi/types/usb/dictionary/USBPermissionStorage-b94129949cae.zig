// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:251
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/USBPermissionStorage",
    .name = "USBPermissionStorage",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 251,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/USBPermissionStorage/dictionary-member/allowedDevices/6a764f246f1f0d8e1c5fb2cd", .name = "allowedDevices", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"allowedDevices\",\"static\":false,\"special\":[],\"type\":\"sequence<AllowedUSBDevice>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/AllowedUSBDevice", .kind = .dictionary, .native_kind = .dictionary, .idl = "AllowedUSBDevice", .name = "AllowedUSBDevice", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "usb.idl", .source_line = 252, .structural_status = .integrated }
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
