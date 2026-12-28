// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/indexeddb/idb.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "DOMStringList";
pub const definition_id = "webref/interface/DOMStringList";
pub const owner = "src/core/webapi/modules/indexeddb/idb.zig";
pub const missing_members = &.{
    structural.Member{ .id = "DOMStringList/special-operation/item/cce6e9bef513a5219e0fa431", .name = "item", .kind = .special_operation, .signature = "{\"kind\":\"special-operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"DOMString?\",\"returnType\":\"DOMString?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "DOMStringList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "DOMStringList/operation/contains/8c3a4f52c58df2f39a271b1e", .name = "contains", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"contains\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{ .{ .name = "string", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
