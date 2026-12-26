// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:165
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGAnimatedString",
    .name = "SVGAnimatedString",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 165,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "SVGAnimatedString/attribute/animVal/de26b1fc6d7d8014d417ecdf", .name = "animVal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animVal\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 167, .structural_status = .integrated }, structural.Member{ .id = "SVGAnimatedString/attribute/baseVal/073498491974c3518faff8b5", .name = "baseVal", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"baseVal\",\"static\":false,\"special\":[],\"type\":\"(DOMString or TrustedScriptURL)\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/e9366acc7782f7b6e95f0f9a", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .{ .id = "webref/interface/TrustedScriptURL", .kind = .interface, .native_kind = .reference, .idl = "TrustedScriptURL", .name = "TrustedScriptURL", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 166, .structural_status = .integrated } },
    .owner = "src/core/webapi/modules/svg/AnimatedString.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
