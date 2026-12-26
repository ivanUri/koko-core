// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:177
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/USBConfiguration",
    .name = "USBConfiguration",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 177,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "USBConfiguration/attribute/configurationName/714fc300c52c7a52c94739bf", .name = "configurationName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"configurationName\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 180, .structural_status = .integrated },
        .{ .id = "USBConfiguration/attribute/configurationValue/362a4f8057a7a7fcc03afb3d", .name = "configurationValue", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"configurationValue\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 179, .structural_status = .integrated },
        .{ .id = "USBConfiguration/attribute/interfaces/8823d51bf838b678ed7c1985", .name = "interfaces", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"interfaces\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<USBInterface>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "USBInterface", .name = "USBInterface", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 181, .structural_status = .integrated },
        .{ .id = "USBConfiguration/constructor/constructor/ea1a57af2e69b64b4d870345", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"USBDevice\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"octet\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "device", .type = .{ .kind = .interface, .native_kind = .reference, .idl = "USBDevice", .name = "USBDevice", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "configurationValue", .type = .{ .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "usb.idl", .source_line = 178, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
