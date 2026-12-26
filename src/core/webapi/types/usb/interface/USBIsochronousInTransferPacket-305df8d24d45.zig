// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:81
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/USBIsochronousInTransferPacket",
    .name = "USBIsochronousInTransferPacket",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 81,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "USBIsochronousInTransferPacket/attribute/data/93602bbe7988577ec200893a", .name = "data", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"data\",\"static\":false,\"special\":[],\"type\":\"DataView?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DataView", .kind = .builtin, .native_kind = .reference, .idl = "DataView", .name = "DataView", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 83, .structural_status = .integrated }, structural.Member{ .id = "USBIsochronousInTransferPacket/attribute/status/1654cc95ab18417fe72f5dda", .name = "status", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"status\",\"static\":false,\"special\":[],\"type\":\"USBTransferStatus\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/USBTransferStatus", .kind = .@"enum", .native_kind = .@"enum", .idl = "USBTransferStatus", .name = "USBTransferStatus", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 84, .structural_status = .integrated }, structural.Member{ .id = "USBIsochronousInTransferPacket/constructor/constructor/b3153021111cb9fe294d03ac", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"USBTransferStatus\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DataView?\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "status", .type = .{ .id = "webref/enum/USBTransferStatus", .kind = .@"enum", .native_kind = .@"enum", .idl = "USBTransferStatus", .name = "USBTransferStatus", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "data", .type = .{ .id = "builtin/DataView", .kind = .builtin, .native_kind = .reference, .idl = "DataView", .name = "DataView", .nullable = true }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "usb.idl", .source_line = 82, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
