// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/collections/NodeList.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "NodeList";
pub const definition_id = "webref/interface/NodeList";
pub const owner = "src/core/webapi/modules/collections/NodeList.zig";
pub const missing_members = &.{
    structural.Member{ .id = "NodeList/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "iterable", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"Node\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 164, .structural_status = .typed },
};

pub const unverified_members = &.{
    structural.Member{ .id = "NodeList/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "dom.idl", .source_line = 163, .structural_status = .typed },
    structural.Member{ .id = "NodeList/operation/item/44ab7807c8815a39f0f5285a", .name = "item", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"item\",\"static\":false,\"special\":[\"getter\"],\"type\":\"Node?\",\"returnType\":\"Node?\",\"arguments\":[{\"type\":\"unsigned long\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .id = "webref/typedef/Node", .kind = .typedef, .native_kind = .typedef, .idl = "Node", .name = "Node", .nullable = true, .target = &.{ .id = "external/dom : : Node", .kind = .external, .native_kind = .reference, .idl = "dom : : Node", .name = "dom : : Node", .nullable = false } }, .arguments = &.{ .{ .name = "index", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "dom.idl", .source_line = 162, .structural_status = .typed },
};
