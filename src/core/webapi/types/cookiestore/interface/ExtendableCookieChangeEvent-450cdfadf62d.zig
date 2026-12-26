// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cookiestore.idl:88
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ExtendableCookieChangeEvent",
    .name = "ExtendableCookieChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "cookiestore.idl",
    .source_line = 88,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "ServiceWorker" },
    .secure_context = false,
    .inheritance = "ExtendableEvent",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ExtendableCookieChangeEvent/attribute/changed/a9944a615b5e0877a3300e48", .name = "changed", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"changed\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CookieListItem>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/CookieListItem", .kind = .dictionary, .native_kind = .dictionary, .idl = "CookieListItem", .name = "CookieListItem", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cookiestore.idl", .source_line = 90, .structural_status = .integrated },
        structural.Member{ .id = "ExtendableCookieChangeEvent/attribute/deleted/c033f03f2822cf6bfb522931", .name = "deleted", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"deleted\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<CookieListItem>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/CookieListItem", .kind = .dictionary, .native_kind = .dictionary, .idl = "CookieListItem", .name = "CookieListItem", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cookiestore.idl", .source_line = 91, .structural_status = .integrated },
        structural.Member{ .id = "ExtendableCookieChangeEvent/constructor/constructor/000a24779b9a919f902f244f", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ExtendableCookieChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/ExtendableCookieChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "ExtendableCookieChangeEventInit", .name = "ExtendableCookieChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "cookiestore.idl", .source_line = 89, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
