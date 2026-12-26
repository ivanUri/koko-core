// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-typed-om.idl:331
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CSSPerspective",
    .name = "CSSPerspective",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-typed-om.idl",
    .source_line = 331,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "LayoutWorklet", "PaintWorklet", "Window", "Worker" },
    .secure_context = false,
    .inheritance = "CSSTransformComponent",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "CSSPerspective/attribute/length/f8671a7b109523ac9da76547", .name = "length", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"length\",\"static\":false,\"special\":[],\"type\":\"CSSPerspectiveValue\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CSSPerspectiveValue", .kind = .typedef, .native_kind = .typedef, .idl = "CSSPerspectiveValue", .name = "CSSPerspectiveValue", .nullable = false, .target = &.{ .id = "union/91691dca1e9fe0071108f0a6", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 333, .structural_status = .integrated }, structural.Member{ .id = "CSSPerspective/constructor/constructor/4e6df212c5fb28f66f745816", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSPerspectiveValue\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{.{ .name = "length", .type = .{ .id = "webref/typedef/CSSPerspectiveValue", .kind = .typedef, .native_kind = .typedef, .idl = "CSSPerspectiveValue", .name = "CSSPerspectiveValue", .nullable = false, .target = &.{ .id = "union/91691dca1e9fe0071108f0a6", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "css-typed-om.idl", .source_line = 332, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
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
