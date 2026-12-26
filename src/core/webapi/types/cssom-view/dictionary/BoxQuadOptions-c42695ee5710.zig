// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom-view.idl:187
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BoxQuadOptions",
    .name = "BoxQuadOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "cssom-view.idl",
    .source_line = 187,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/BoxQuadOptions/dictionary-member/box/4711cc8af3293e56e7d3283c", .name = "box", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"box\",\"static\":false,\"special\":[],\"type\":\"CSSBoxType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "CSSBoxType", .name = "CSSBoxType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"border\"", .source_file = "cssom-view.idl", .source_line = 188, .structural_status = .integrated },
        .{ .id = "dictionary/BoxQuadOptions/dictionary-member/relativeTo/5a90da5d08600d64daef6ed0", .name = "relativeTo", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"relativeTo\",\"static\":false,\"special\":[],\"type\":\"GeometryNode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GeometryNode", .name = "GeometryNode", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cssom-view.idl", .source_line = 189, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
