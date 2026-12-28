// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/collections/HTMLCollection.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "HTMLCollection";
pub const definition_id = "webref/interface/HTMLCollection";
pub const owner = "src/core/webapi/modules/collections/HTMLCollection.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "HTMLCollection/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/dom.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "HTMLCollection/special-operation/item/cce6e9bef513a5219e0fa431", .name = "item", .kind = .special_operation, .signature = "{\"kind\":\"special-operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Element?\",\"returnType\":\"Element?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/dom.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "HTMLCollection/special-operation/namedItem/4ac156443224b59ddc9efbff", .name = "namedItem", .kind = .special_operation, .signature = "{\"kind\":\"special-operation\",\"name\":\"namedItem\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Element?\",\"returnType\":\"Element?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/dom.json", .source_line = 0, .structural_status = .typed },
};
