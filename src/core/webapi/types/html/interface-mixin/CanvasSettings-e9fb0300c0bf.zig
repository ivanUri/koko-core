// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1374
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/CanvasSettings",
    .name = "CanvasSettings",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1374,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/CanvasSettings/operation/getContextAttributes/c837903b7d36f2995d267145", .name = "getContextAttributes", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getContextAttributes\",\"static\":false,\"special\":[],\"type\":\"CanvasRenderingContext2DSettings\",\"returnType\":\"CanvasRenderingContext2DSettings\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/CanvasRenderingContext2DSettings", .kind = .dictionary, .native_kind = .dictionary, .idl = "CanvasRenderingContext2DSettings", .name = "CanvasRenderingContext2DSettings", .nullable = false }, .return_type = .{ .id = "webref/dictionary/CanvasRenderingContext2DSettings", .kind = .dictionary, .native_kind = .dictionary, .idl = "CanvasRenderingContext2DSettings", .name = "CanvasRenderingContext2DSettings", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1376, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface_mixin,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
