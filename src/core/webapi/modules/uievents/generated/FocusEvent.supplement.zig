// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/FocusEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "FocusEvent";
pub const definition_id = "webref/interface/FocusEvent";
pub const owner = "src/core/webapi/modules/event/FocusEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "FocusEvent/attribute/relatedTarget/f200dca23ba9f3506214ab61", .name = "relatedTarget", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"relatedTarget\",\"static\":false,\"special\":[],\"type\":\"EventTarget?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/EventTarget", .kind = .interface, .native_kind = .reference, .idl = "EventTarget", .name = "EventTarget", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/uievents.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "FocusEvent/constructor/constructor/8d728009c5b116f5ceeb2bed", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"FocusEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/FocusEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "FocusEventInit", .name = "FocusEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/uievents.json", .source_line = 0, .structural_status = .typed },
};
