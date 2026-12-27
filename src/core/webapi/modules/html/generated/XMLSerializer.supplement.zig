// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/dom/XMLSerializer.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "XMLSerializer";
pub const definition_id = "webref/interface/XMLSerializer";
pub const owner = "src/core/webapi/modules/dom/XMLSerializer.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "XMLSerializer/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "XMLSerializer/operation/serializeToString/70161b4347b916ffef0a351c", .name = "serializeToString", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"serializeToString\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":\"DOMString\",\"arguments\":[{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .arguments = &.{ .{ .name = "root", .type = .{ .id = "webref/interface/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
