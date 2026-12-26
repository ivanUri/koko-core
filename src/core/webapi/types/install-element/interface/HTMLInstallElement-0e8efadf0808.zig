// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: install-element.idl:19
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLInstallElement",
    .name = "HTMLInstallElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "install-element.idl",
    .source_line = 19,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLInstallElement/attribute/invalidReason/9c77ef3572fa9e933179acc9", .name = "invalidReason", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"invalidReason\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "install-element.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "HTMLInstallElement/attribute/isValid/fde5376d4c842420857aaab5", .name = "isValid", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isValid\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "install-element.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "HTMLInstallElement/attribute/manifest/3302e669f030ec537f67a86a", .name = "manifest", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"manifest\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "install-element.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "HTMLInstallElement/attribute/manifestId/9d3a1f97ed7796b21d518ac6", .name = "manifestId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"manifestId\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "install-element.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "HTMLInstallElement/attribute/onvalidationstatuschange/ccc9846f9cf300532c4cdab8", .name = "onvalidationstatuschange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onvalidationstatuschange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "install-element.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "HTMLInstallElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "install-element.idl", .source_line = 20, .structural_status = .integrated }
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
