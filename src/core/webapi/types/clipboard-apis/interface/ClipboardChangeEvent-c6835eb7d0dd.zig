// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: clipboard-apis.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ClipboardChangeEvent",
    .name = "ClipboardChangeEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "clipboard-apis.idl",
    .source_line = 22,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ClipboardChangeEvent/attribute/changeId/bfbe8a113916ac3bffa1f36b", .name = "changeId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"changeId\",\"static\":false,\"special\":[],\"type\":\"bigint\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/bigint", .kind = .builtin, .native_kind = .bigint, .idl = "bigint", .name = "bigint", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "clipboard-apis.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "ClipboardChangeEvent/attribute/types/6d78f876851c034c4f87303f", .name = "types", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"types\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "clipboard-apis.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "ClipboardChangeEvent/constructor/constructor/7ac219017432473f40691567", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"ClipboardChangeEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/ClipboardChangeEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "ClipboardChangeEventInit", .name = "ClipboardChangeEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "clipboard-apis.idl", .source_line = 23, .structural_status = .integrated }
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
