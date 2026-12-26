// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-viewport.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Viewport",
    .name = "Viewport",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-viewport.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "Viewport/attribute/segments/491327e69879228a5f92b204", .name = "segments", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"segments\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<DOMRect>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = true, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "DOMRect", .name = "DOMRect", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-viewport.idl", .source_line = 12, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
