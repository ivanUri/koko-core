// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: edit-context.idl:84
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TextFormatUpdateEvent",
    .name = "TextFormatUpdateEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "edit-context.idl",
    .source_line = 84,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TextFormatUpdateEvent/constructor/constructor/6aef4b351712028c80ac7f23", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TextFormatUpdateEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/TextFormatUpdateEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TextFormatUpdateEventInit", .name = "TextFormatUpdateEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "edit-context.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "TextFormatUpdateEvent/operation/getTextFormats/c6d13e1fcf371b928566828b", .name = "getTextFormats", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getTextFormats\",\"static\":false,\"special\":[],\"type\":\"sequence<TextFormat>\",\"returnType\":\"sequence<TextFormat>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/TextFormat", .kind = .interface, .native_kind = .reference, .idl = "TextFormat", .name = "TextFormat", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/TextFormat", .kind = .interface, .native_kind = .reference, .idl = "TextFormat", .name = "TextFormat", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 86, .structural_status = .integrated }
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
