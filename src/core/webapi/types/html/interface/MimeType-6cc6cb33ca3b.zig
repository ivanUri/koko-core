// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2622
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MimeType",
    .name = "MimeType",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2622,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MimeType/attribute/description/c486ca7d06b638ae32aff819", .name = "description", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"description\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2624, .structural_status = .integrated },
        structural.Member{ .id = "MimeType/attribute/enabledPlugin/b51a48ed387a8ed690e6cc38", .name = "enabledPlugin", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"enabledPlugin\",\"static\":false,\"special\":[],\"type\":\"Plugin\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Plugin", .kind = .interface, .native_kind = .reference, .idl = "Plugin", .name = "Plugin", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2626, .structural_status = .integrated },
        structural.Member{ .id = "MimeType/attribute/suffixes/ea2b88743cb8739bec33146d", .name = "suffixes", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"suffixes\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2625, .structural_status = .integrated },
        structural.Member{ .id = "MimeType/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2623, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/html/PluginArray.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
