// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: document-picture-in-picture.idl:28
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DocumentPictureInPictureEvent",
    .name = "DocumentPictureInPictureEvent",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "document-picture-in-picture.idl",
    .source_line = 28,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DocumentPictureInPictureEvent/attribute/window/355a50111b5ecee8a744cec7", .name = "window", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"window\",\"static\":false,\"special\":[],\"type\":\"Window\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Window", .kind = .interface, .native_kind = .reference, .idl = "Window", .name = "Window", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "document-picture-in-picture.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "DocumentPictureInPictureEvent/constructor/constructor/b8102324d746361240d04c88", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"DocumentPictureInPictureEventInit\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "eventInitDict", .type = .{ .id = "webref/dictionary/DocumentPictureInPictureEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DocumentPictureInPictureEventInit", .name = "DocumentPictureInPictureEventInit", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "document-picture-in-picture.idl", .source_line = 29, .structural_status = .integrated }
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
