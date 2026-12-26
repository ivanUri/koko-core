// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2223
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PromiseRejectionEvent",
    .name = "PromiseRejectionEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2223,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "*" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PromiseRejectionEvent/attribute/promise/4c0ea742a9ac8ea7d5f20478", .name = "promise", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"promise\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2226, .structural_status = .integrated },
        structural.Member{ .id = "PromiseRejectionEvent/attribute/reason/89242c4d17e46cd427f27e4f", .name = "reason", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2227, .structural_status = .integrated },
        structural.Member{ .id = "PromiseRejectionEvent/constructor/constructor/cd23bf05e5075d4acdc5e49a", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PromiseRejectionEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PromiseRejectionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PromiseRejectionEventInit", .name = "PromiseRejectionEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 2224, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/PromiseRejectionEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
