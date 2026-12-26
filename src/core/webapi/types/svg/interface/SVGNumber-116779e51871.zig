// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: SVG.idl:44
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SVGNumber",
    .name = "SVGNumber",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "SVG.idl",
    .source_line = 44,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "SVGNumber/attribute/value/979f5a2a306dc8e8a6b00afa", .name = "value", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"value\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "SVG.idl", .source_line = 45, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/svg/Number.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
