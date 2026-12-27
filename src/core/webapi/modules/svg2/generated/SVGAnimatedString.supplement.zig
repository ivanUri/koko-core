// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/svg/AnimatedString.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "SVGAnimatedString";
pub const definition_id = "webref/interface/SVGAnimatedString";
pub const owner = "src/core/webapi/modules/svg/AnimatedString.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "SVGAnimatedString/attribute/animVal/de26b1fc6d7d8014d417ecdf", .name = "animVal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animVal\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/SVG2.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "SVGAnimatedString/attribute/baseVal/073498491974c3518faff8b5", .name = "baseVal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"baseVal\",\"static\":false,\"special\":[],\"type\":\"(DOMString or TrustedScriptURL)\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/e9366acc7782f7b6e95f0f9a", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "webref/interface/TrustedScriptURL", .kind = .interface, .native_kind = .reference, .idl = "TrustedScriptURL", .name = "TrustedScriptURL", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/SVG2.json", .source_line = 0, .structural_status = .typed },
};
