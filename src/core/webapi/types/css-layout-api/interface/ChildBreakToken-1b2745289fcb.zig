// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:94
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ChildBreakToken",
    .name = "ChildBreakToken",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 94,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{"LayoutWorklet"},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "ChildBreakToken/attribute/breakType/f565f05b897c33c307ca5c7d", .name = "breakType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"breakType\",\"static\":false,\"special\":[],\"type\":\"BreakType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/BreakType", .kind = .@"enum", .native_kind = .@"enum", .idl = "BreakType", .name = "BreakType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 95, .structural_status = .integrated }, structural.Member{ .id = "ChildBreakToken/attribute/child/b53a6980f7f912179d35c5ee", .name = "child", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"child\",\"static\":false,\"special\":[],\"type\":\"LayoutChild\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/LayoutChild", .kind = .interface, .native_kind = .reference, .idl = "LayoutChild", .name = "LayoutChild", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 96, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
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
