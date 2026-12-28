// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/HIDConnectionEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "HIDConnectionEvent";
pub const definition_id = "webref/interface/HIDConnectionEvent";
pub const owner = "src/core/webapi/modules/event/data/HIDConnectionEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "HIDConnectionEvent/attribute/device/ed970cac4a98ceb3a89672d6", .name = "device", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"device\",\"static\":false,\"special\":[],\"type\":\"HIDDevice\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HIDDevice", .kind = .interface, .native_kind = .reference, .idl = "HIDDevice", .name = "HIDDevice", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/hid.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "HIDConnectionEvent/constructor/constructor/06f9a7843cee555dd3984b13", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"HIDConnectionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/HIDConnectionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "HIDConnectionEventInit", .name = "HIDConnectionEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/hid.json", .source_line = 0, .structural_status = .typed },
};
