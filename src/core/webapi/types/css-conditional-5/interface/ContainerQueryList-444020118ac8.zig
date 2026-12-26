// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-conditional-5.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ContainerQueryList",
    .name = "ContainerQueryList",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-conditional-5.idl",
    .source_line = 23,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ContainerQueryList/attribute/matches/2900c7c2e82f73e60b0c23aa", .name = "matches", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"matches\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional-5.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "ContainerQueryList/attribute/query/d9386d3f8c3d229e4df4d70e", .name = "query", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"query\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-conditional-5.idl", .source_line = 24, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
