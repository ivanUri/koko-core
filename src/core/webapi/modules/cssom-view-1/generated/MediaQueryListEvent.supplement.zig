// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/MediaQueryListEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "MediaQueryListEvent";
pub const definition_id = "webref/interface/MediaQueryListEvent";
pub const owner = "src/core/webapi/modules/event/data/MediaQueryListEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "MediaQueryListEvent/attribute/matches/2900c7c2e82f73e60b0c23aa", .name = "matches", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"matches\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/cssom-view-1.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "MediaQueryListEvent/attribute/media/5072922c0c7ecaa80cba59df", .name = "media", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"media\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/cssom-view-1.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "MediaQueryListEvent/constructor/constructor/69045cb8b96cac9f1e6c6a95", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"MediaQueryListEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/MediaQueryListEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaQueryListEventInit", .name = "MediaQueryListEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/cssom-view-1.json", .source_line = 0, .structural_status = .typed },
};
