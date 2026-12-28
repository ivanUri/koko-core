// Koko generated Web API stub; status: STUB; do not hand-edit.

// Structural member supplement; it is not a second runtime owner and is not registered globally.
// Owner: src/core/webapi/modules/event/data/PictureInPictureEvent.zig
const structural = @import("../../../types/Structural.zig");

pub const interface_name = "PictureInPictureEvent";
pub const definition_id = "webref/interface/PictureInPictureEvent";
pub const owner = "src/core/webapi/modules/event/data/PictureInPictureEvent.zig";
pub const missing_members = &.{
};

pub const unverified_members = &.{
    structural.Member{ .id = "PictureInPictureEvent/attribute/pictureInPictureWindow/645e7f99fc01f82e13232884", .name = "pictureInPictureWindow", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pictureInPictureWindow\",\"static\":false,\"special\":[],\"type\":\"PictureInPictureWindow\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PictureInPictureWindow", .kind = .interface, .native_kind = .reference, .idl = "PictureInPictureWindow", .name = "PictureInPictureWindow", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "idlparsed/picture-in-picture.json", .source_line = 0, .structural_status = .typed },
    structural.Member{ .id = "PictureInPictureEvent/constructor/constructor/8724bf83d84c146d0d46cc7b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PictureInPictureEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PictureInPictureEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PictureInPictureEventInit", .name = "PictureInPictureEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "idlparsed/picture-in-picture.json", .source_line = 0, .structural_status = .typed },
};
