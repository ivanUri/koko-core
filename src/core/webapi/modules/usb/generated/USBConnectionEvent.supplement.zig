// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/USBConnectionEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "USBConnectionEvent";
pub const definition_id = "webref/interface/USBConnectionEvent";
pub const owner = "src/core/webapi/modules/event/data/USBConnectionEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "USBConnectionEvent/attribute/device/ed970cac4a98ceb3a89672d6", .name = "device", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"device\",\"static\":false,\"special\":[],\"type\":\"USBDevice\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/USBDevice", .kind = .interface, .native_kind = .reference, .idl = "USBDevice", .name = "USBDevice", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/usb.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "USBConnectionEvent/constructor/constructor/5f7d323bf0db0fdeab708318", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"USBConnectionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/USBConnectionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "USBConnectionEventInit", .name = "USBConnectionEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/usb.json", .source_line = 0, .structural_status = .typed },
};
