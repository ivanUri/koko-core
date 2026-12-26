// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:200
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/USBAlternateInterface",
    .name = "USBAlternateInterface",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 200,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "USBAlternateInterface/attribute/alternateSetting/4b7770d3b845877bb81a17bd", .name = "alternateSetting", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"alternateSetting\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 202, .structural_status = .integrated },
        structural.Member{ .id = "USBAlternateInterface/attribute/endpoints/91762d43e18f3f323ea512f5", .name = "endpoints", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"endpoints\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<USBEndpoint>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/USBEndpoint", .kind = .interface, .native_kind = .reference, .idl = "USBEndpoint", .name = "USBEndpoint", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 207, .structural_status = .integrated },
        structural.Member{ .id = "USBAlternateInterface/attribute/interfaceClass/edcd49e04a99522654201099", .name = "interfaceClass", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interfaceClass\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 203, .structural_status = .integrated },
        structural.Member{ .id = "USBAlternateInterface/attribute/interfaceName/e6cb2dd82a53e374e84885dd", .name = "interfaceName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interfaceName\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 206, .structural_status = .integrated },
        structural.Member{ .id = "USBAlternateInterface/attribute/interfaceProtocol/c35764d5069c8bf127a73c1e", .name = "interfaceProtocol", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interfaceProtocol\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 205, .structural_status = .integrated },
        structural.Member{ .id = "USBAlternateInterface/attribute/interfaceSubclass/1730f74a99936ceb5c460537", .name = "interfaceSubclass", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interfaceSubclass\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 204, .structural_status = .integrated },
        structural.Member{ .id = "USBAlternateInterface/constructor/constructor/0f7d98095dd16b39d1e4aa49", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"USBInterface\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"octet\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "deviceInterface", .type = .{ .id = "webref/interface/USBInterface", .kind = .interface, .native_kind = .reference, .idl = "USBInterface", .name = "USBInterface", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "alternateSetting", .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "usb.idl", .source_line = 201, .structural_status = .integrated }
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
