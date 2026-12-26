// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/collections/HTMLFormControlsCollection.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "HTMLFormControlsCollection";
pub const definition_id = "webref/interface/HTMLFormControlsCollection";
pub const owner = "src/core/webapi/modules/collections/HTMLFormControlsCollection.zig";
pub const missing_members = &.{};

pub const unverified_members = &.{
    structural.Member{ .id = "HTMLFormControlsCollection/operation/namedItem/91b65dbbbdbac4e5f766ebff", .name = "namedItem", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"namedItem\",\"static\":false,\"special\":[\"getter\"],\"type\":\"(RadioNodeList or Element)?\",\"returnType\":\"(RadioNodeList or Element)?\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/0cd379964bd51680a9c701a1", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = true, .children = &.{ .{ .id = "webref/interface/RadioNodeList", .kind = .interface, .native_kind = .reference, .idl = "RadioNodeList", .name = "RadioNodeList", .nullable = false }, .{ .id = "webref/typedef/Element", .kind = .interface, .native_kind = .reference, .idl = "Element", .name = "Element", .nullable = false } } }, .return_type = .{ .id = "union/b5ab3c8136db579d3adb354c", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = true, .children = &.{ .{ .id = "webref/interface/RadioNodeList", .kind = .interface, .native_kind = .reference, .idl = "RadioNodeList", .name = "RadioNodeList", .nullable = false }, .{ .id = "webref/typedef/Element", .kind = .typedef, .native_kind = .typedef, .idl = "Element", .name = "Element", .nullable = false, .target = &.{ .id = "external/dom : : Element", .kind = .external, .native_kind = .reference, .idl = "dom : : Element", .name = "dom : : Element", .nullable = false } } } }, .arguments = &.{.{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "html.idl", .source_line = 20, .structural_status = .typed },
};
