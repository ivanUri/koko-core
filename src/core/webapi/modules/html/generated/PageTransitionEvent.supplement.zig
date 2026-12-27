// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/PageTransitionEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PageTransitionEvent";
pub const definition_id = "webref/interface/PageTransitionEvent";
pub const owner = "src/core/webapi/modules/event/PageTransitionEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "PageTransitionEvent/attribute/persisted/d5737537c21e3d80c3d64ffa", .name = "persisted", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"persisted\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PageTransitionEvent/constructor/constructor/f3f661f6a2f327c772b95490", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PageTransitionEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PageTransitionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PageTransitionEventInit", .name = "PageTransitionEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
