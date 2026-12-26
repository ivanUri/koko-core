// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:3220
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/External",
    .name = "External",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 3220,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "External/operation/AddSearchProvider/a5830873e8df386883ebdb88", .name = "AddSearchProvider", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"AddSearchProvider\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3221, .structural_status = .integrated },
        .{ .id = "External/operation/IsSearchProviderInstalled/8d3c5a5e32f6126eec079fab", .name = "IsSearchProviderInstalled", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"IsSearchProviderInstalled\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 3222, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/base/Chrome.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};
