// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/collections/HTMLFormControlsCollection.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "HTMLFormControlsCollection";
pub const definition_id = "webref/interface/HTMLFormControlsCollection";
pub const owner = "src/core/webapi/modules/collections/HTMLFormControlsCollection.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "HTMLFormControlsCollection/special-operation/namedItem/4ac156443224b59ddc9efbff", .name = "namedItem", .kind = .special_operation, .signature = "{\"kind\":\"special-operation\",\"name\":\"namedItem\",\"static\":false,\"special\":[\"getter\"],\"type\":\"(RadioNodeList or Element)?\",\"returnType\":\"(RadioNodeList or Element)?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/0cd379964bd51680a9c701a1", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = true, .children = &.{ .{ .id = "webref/interface/RadioNodeList", .kind = .interface, .native_kind = .reference, .idl = "RadioNodeList", .name = "RadioNodeList", .nullable = false }, .{ .id = "webref/interface/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/html.json", .source_line = 0, .structural_status = .typed },
};
