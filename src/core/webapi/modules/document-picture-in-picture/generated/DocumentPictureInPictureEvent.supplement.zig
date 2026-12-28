// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/DocumentPictureInPictureEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "DocumentPictureInPictureEvent";
pub const definition_id = "webref/interface/DocumentPictureInPictureEvent";
pub const owner = "src/core/webapi/modules/event/data/DocumentPictureInPictureEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "DocumentPictureInPictureEvent/attribute/window/355a50111b5ecee8a744cec7", .name = "window", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"window\",\"static\":false,\"special\":[],\"type\":\"Window\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Window", .kind = .interface, .native_kind = .reference, .idl = "Window", .name = "Window", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/document-picture-in-picture.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "DocumentPictureInPictureEvent/constructor/constructor/b8102324d746361240d04c88", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DocumentPictureInPictureEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/DocumentPictureInPictureEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DocumentPictureInPictureEventInit", .name = "DocumentPictureInPictureEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/document-picture-in-picture.json", .source_line = 0, .structural_status = .typed },
};
