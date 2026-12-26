// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: edit-context.idl:95
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CharacterBoundsUpdateEvent",
    .name = "CharacterBoundsUpdateEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "edit-context.idl",
    .source_line = 95,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CharacterBoundsUpdateEvent/attribute/rangeEnd/8d69872e8bfc8e236f8e1d22", .name = "rangeEnd", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rangeEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 98, .structural_status = .integrated },
        structural.Member{ .id = "CharacterBoundsUpdateEvent/attribute/rangeStart/448eac97ceba0d843316a575", .name = "rangeStart", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rangeStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "edit-context.idl", .source_line = 97, .structural_status = .integrated },
        structural.Member{ .id = "CharacterBoundsUpdateEvent/constructor/constructor/f0bf98aa255eb41e24a373c6", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CharacterBoundsUpdateEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/CharacterBoundsUpdateEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "CharacterBoundsUpdateEventInit", .name = "CharacterBoundsUpdateEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "edit-context.idl", .source_line = 96, .structural_status = .integrated }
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
