// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/CharacterBoundsUpdateEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "CharacterBoundsUpdateEvent";
pub const definition_id = "webref/interface/CharacterBoundsUpdateEvent";
pub const owner = "src/core/webapi/modules/event/data/CharacterBoundsUpdateEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "CharacterBoundsUpdateEvent/attribute/rangeEnd/8d69872e8bfc8e236f8e1d22", .name = "rangeEnd", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rangeEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/edit-context.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CharacterBoundsUpdateEvent/attribute/rangeStart/448eac97ceba0d843316a575", .name = "rangeStart", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rangeStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/edit-context.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "CharacterBoundsUpdateEvent/constructor/constructor/f0bf98aa255eb41e24a373c6", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CharacterBoundsUpdateEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/CharacterBoundsUpdateEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "CharacterBoundsUpdateEventInit", .name = "CharacterBoundsUpdateEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/edit-context.json", .source_line = 0, .structural_status = .typed },
};
