// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-layout-api.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LayoutWorkletGlobalScope",
    .name = "LayoutWorkletGlobalScope",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-layout-api.idl",
    .source_line = 12,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{"LayoutWorklet"},
    .secure_context = false,
    .inheritance = "WorkletGlobalScope",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "LayoutWorkletGlobalScope/operation/registerLayout/237aea7d4b7e46d061271149", .name = "registerLayout", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"registerLayout\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"VoidFunction\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "name", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "layoutCtor", .type = .{ .id = "webref/callback/VoidFunction", .kind = .callback, .native_kind = .callback, .idl = "VoidFunction", .name = "VoidFunction", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-layout-api.idl", .source_line = 13, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
