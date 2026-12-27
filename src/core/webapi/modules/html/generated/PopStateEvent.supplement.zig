// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/PopStateEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PopStateEvent";
pub const definition_id = "webref/interface/PopStateEvent";
pub const owner = "src/core/webapi/modules/event/PopStateEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "PopStateEvent/attribute/hasUAVisualTransition/e6452d0211a404d2092f3699", .name = "hasUAVisualTransition", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"hasUAVisualTransition\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PopStateEvent/attribute/state/374014d2031e0a2d77d22fa1", .name = "state", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PopStateEvent/constructor/constructor/bd7b77c67f21bfdb0a9a09db", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PopStateEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PopStateEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PopStateEventInit", .name = "PopStateEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
