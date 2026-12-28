// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/FontFaceSetLoadEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "FontFaceSetLoadEvent";
pub const definition_id = "webref/interface/FontFaceSetLoadEvent";
pub const owner = "src/core/webapi/modules/event/data/FontFaceSetLoadEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "FontFaceSetLoadEvent/attribute/fontfaces/62cefabb6de242235ce9189a", .name = "fontfaces", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fontfaces\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<FontFace>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/FontFace", .kind = .interface, .native_kind = .reference, .idl = "FontFace", .name = "FontFace", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/css-font-loading-3.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "FontFaceSetLoadEvent/constructor/constructor/447f65dfcc4382d9c96077ae", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"FontFaceSetLoadEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{}\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/FontFaceSetLoadEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "FontFaceSetLoadEventInit", .name = "FontFaceSetLoadEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{}", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/css-font-loading-3.json", .source_line = 0, .structural_status = .typed },
};
