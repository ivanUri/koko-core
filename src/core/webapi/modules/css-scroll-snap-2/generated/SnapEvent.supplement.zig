// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/SnapEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "SnapEvent";
pub const definition_id = "webref/interface/SnapEvent";
pub const owner = "src/core/webapi/modules/event/data/SnapEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "SnapEvent/attribute/snapTargetBlock/132dce1e9aa80ada4b18d62b", .name = "snapTargetBlock", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"snapTargetBlock\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-scroll-snap-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "SnapEvent/attribute/snapTargetInline/1acbb966c96acf11c83f7cb4", .name = "snapTargetInline", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"snapTargetInline\",\"static\":false,\"special\":[],\"type\":\"Node?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Node", .kind = .interface, .native_kind = .reference, .idl = "Node", .name = "Node", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-scroll-snap-2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "SnapEvent/constructor/constructor/70da5777e300ab4e0ffe86c6", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"SnapEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/SnapEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "SnapEventInit", .name = "SnapEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/css-scroll-snap-2.json", .source_line = 0, .structural_status = .typed },
};
