// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:188
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/USBInterface",
    .name = "USBInterface",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 188,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "USBInterface/attribute/alternate/8322835ceca4c5c716a90cc2", .name = "alternate", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alternate\",\"static\":false,\"special\":[],\"type\":\"USBAlternateInterface\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/USBAlternateInterface", .kind = .interface, .native_kind = .reference, .idl = "USBAlternateInterface", .name = "USBAlternateInterface", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 191, .structural_status = .integrated },
        structural.Member{ .id = "USBInterface/attribute/alternates/38b5c34e772c53cd307b4942", .name = "alternates", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alternates\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<USBAlternateInterface>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/USBAlternateInterface", .kind = .interface, .native_kind = .reference, .idl = "USBAlternateInterface", .name = "USBAlternateInterface", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 192, .structural_status = .integrated },
        structural.Member{ .id = "USBInterface/attribute/claimed/f763593b7af6e889505b0fdb", .name = "claimed", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"claimed\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 193, .structural_status = .integrated },
        structural.Member{ .id = "USBInterface/attribute/interfaceNumber/ee5e352a18359b075f70764d", .name = "interfaceNumber", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interfaceNumber\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 190, .structural_status = .integrated },
        structural.Member{ .id = "USBInterface/constructor/constructor/26aca9f86e5fc333b80efa8d", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"USBConfiguration\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"octet\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "configuration", .type = .{ .id = "webref/interface/USBConfiguration", .kind = .interface, .native_kind = .reference, .idl = "USBConfiguration", .name = "USBConfiguration", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "interfaceNumber", .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "usb.idl", .source_line = 189, .structural_status = .integrated }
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
