// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2586
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/NavigatorPlugins",
    .name = "NavigatorPlugins",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2586,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/NavigatorPlugins/attribute/mimeTypes/a29a37f4089e5ae06be3d1ab", .name = "mimeTypes", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"mimeTypes\",\"static\":false,\"special\":[],\"type\":\"MimeTypeArray\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MimeTypeArray", .kind = .interface, .native_kind = .reference, .idl = "MimeTypeArray", .name = "MimeTypeArray", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2588, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/NavigatorPlugins/attribute/pdfViewerEnabled/56820d8b3a0436bee68a0961", .name = "pdfViewerEnabled", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pdfViewerEnabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2590, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/NavigatorPlugins/attribute/plugins/f6059e5c4cc29cf49ba8d068", .name = "plugins", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"plugins\",\"static\":false,\"special\":[],\"type\":\"PluginArray\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PluginArray", .kind = .interface, .native_kind = .reference, .idl = "PluginArray", .name = "PluginArray", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2587, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/NavigatorPlugins/operation/javaEnabled/e6a7b46b18312cb78942c991", .name = "javaEnabled", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"javaEnabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2589, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
