// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:156
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SmartCardError",
    .name = "SmartCardError",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 156,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "SharedWorker", "Window" },
    .secure_context = true,
    .inheritance = "DOMException",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "SmartCardError/attribute/responseCode/3d1578b32e96af2314a6ed26", .name = "responseCode", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"responseCode\",\"static\":false,\"special\":[],\"type\":\"SmartCardResponseCode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SmartCardResponseCode", .kind = .@"enum", .native_kind = .@"enum", .idl = "SmartCardResponseCode", .name = "SmartCardResponseCode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 158, .structural_status = .integrated }, structural.Member{ .id = "SmartCardError/constructor/constructor/5d4c77952416cb915742b6d2", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"\\\"\",\"extendedAttributes\":[]},{\"type\":\"SmartCardErrorOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "message", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"\"", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/SmartCardErrorOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "SmartCardErrorOptions", .name = "SmartCardErrorOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 157, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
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
