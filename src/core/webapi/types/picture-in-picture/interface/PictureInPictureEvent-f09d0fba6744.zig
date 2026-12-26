// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: picture-in-picture.idl:34
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PictureInPictureEvent",
    .name = "PictureInPictureEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "picture-in-picture.idl",
    .source_line = 34,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PictureInPictureEvent/attribute/pictureInPictureWindow/645e7f99fc01f82e13232884", .name = "pictureInPictureWindow", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pictureInPictureWindow\",\"static\":false,\"special\":[],\"type\":\"PictureInPictureWindow\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PictureInPictureWindow", .kind = .interface, .native_kind = .reference, .idl = "PictureInPictureWindow", .name = "PictureInPictureWindow", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "picture-in-picture.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "PictureInPictureEvent/constructor/constructor/8724bf83d84c146d0d46cc7b", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"PictureInPictureEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/PictureInPictureEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "PictureInPictureEventInit", .name = "PictureInPictureEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "picture-in-picture.idl", .source_line = 35, .structural_status = .integrated }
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
