// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/dom/XPathExpression.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "XPathExpression";
pub const definition_id = "webref/interface/XPathExpression";
pub const owner = "src/core/webapi/modules/dom/XPathExpression.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "XPathExpression/operation/evaluate/a391dd6149fb32b1b74f5fd3", .name = "evaluate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"evaluate\",\"static\":false,\"special\":[],\"type\":\"XPathResult\",\"returnType\":\"XPathResult\",\"arguments\":[{\"type\":\"Node\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"unsigned short\",\"optional\":true,\"variadic\":false,\"default\":\"0\",\"extendedAttributes\":[]},{\"type\":\"XPathResult?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = false }, .return_type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = false }, .arguments = &.{ .{ .name = "contextNode", .type = .{ .id = "webref/interface/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "type", .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .optional = true, .variadic = false, .default_value = "0", .extended_attributes_json = "[]" }, .{ .name = "result", .type = .{ .id = "webref/interface/XPathResult", .kind = .interface, .native_kind = .reference, .idl = "XPathResult", .name = "XPathResult", .nullable = true }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/dom.json", .source_line = 0, .structural_status = .typed },
};
