// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1704
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CustomStateSet",
    .name = "CustomStateSet",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1704,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "CustomStateSet/setlike/anonymous/71edd66b8fa5c1be82c31cc0", .name = "", .kind = .setlike, .signature = "{\"kind\":\"setlike\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1705, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
