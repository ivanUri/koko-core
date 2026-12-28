// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/WebGLContextEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "WebGLContextEvent";
pub const definition_id = "webref/interface/WebGLContextEvent";
pub const owner = "src/core/webapi/modules/event/data/WebGLContextEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "WebGLContextEvent/attribute/statusMessage/4d5729cba7399895a4999df8", .name = "statusMessage", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"statusMessage\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/webgl1.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "WebGLContextEvent/constructor/constructor/34f9eb21ebfc336a445dfb0a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"WebGLContextEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInit", .type = .{ .id = "webref/dictionary/WebGLContextEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "WebGLContextEventInit", .name = "WebGLContextEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/webgl1.json", .source_line = 0, .structural_status = .typed },
};
