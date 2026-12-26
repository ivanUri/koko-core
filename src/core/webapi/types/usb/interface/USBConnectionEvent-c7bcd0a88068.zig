// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: usb.idl:46
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/USBConnectionEvent",
    .name = "USBConnectionEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "usb.idl",
    .source_line = 46,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "USBConnectionEvent/attribute/device/ed970cac4a98ceb3a89672d6", .name = "device", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"device\",\"static\":false,\"special\":[],\"type\":\"USBDevice\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/USBDevice", .kind = .interface, .native_kind = .reference, .idl = "USBDevice", .name = "USBDevice", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "usb.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "USBConnectionEvent/constructor/constructor/5f7d323bf0db0fdeab708318", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"USBConnectionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/USBConnectionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "USBConnectionEventInit", .name = "USBConnectionEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "usb.idl", .source_line = 47, .structural_status = .integrated }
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
