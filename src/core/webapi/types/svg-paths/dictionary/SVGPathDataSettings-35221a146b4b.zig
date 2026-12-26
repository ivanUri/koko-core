// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: svg-paths.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SVGPathDataSettings",
    .name = "SVGPathDataSettings",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "svg-paths.idl",
    .source_line = 12,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/SVGPathDataSettings/dictionary-member/normalize/a11d51c5428aabee2d12a89c", .name = "normalize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"normalize\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "svg-paths.idl", .source_line = 13, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
