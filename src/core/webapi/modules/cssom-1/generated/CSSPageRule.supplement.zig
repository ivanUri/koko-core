// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/css/CSSPageRule.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CSSPageRule";
pub const definition_id = "webref/interface/CSSPageRule";
pub const owner = "src/core/webapi/modules/css/CSSPageRule.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "CSSPageRule/attribute/selectorText/fe391863a1ca2d468ff4c9f0", .name = "selectorText", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selectorText\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/cssom-1.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CSSPageRule/attribute/style/609e76a8f73d53de4f472fe1", .name = "style", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"style\",\"static\":false,\"special\":[],\"type\":\"CSSPageDescriptors\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSPageDescriptors", .kind = .interface, .native_kind = .reference, .idl = "CSSPageDescriptors", .name = "CSSPageDescriptors", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/cssom-1.json", .source_line = 0, .structural_status = .typed },
};
