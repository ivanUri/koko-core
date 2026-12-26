// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: document-picture-in-picture.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/DocumentPictureInPicture",
    .name = "DocumentPictureInPicture",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "document-picture-in-picture.idl",
    .source_line = 13,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "DocumentPictureInPicture/attribute/onenter/90b58ea64623039aa1f07f01", .name = "onenter", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onenter\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "document-picture-in-picture.idl", .source_line = 17, .structural_status = .integrated },
        structural.Member{ .id = "DocumentPictureInPicture/attribute/window/355a50111b5ecee8a744cec7", .name = "window", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"window\",\"static\":false,\"special\":[],\"type\":\"Window\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Window", .kind = .interface, .native_kind = .reference, .idl = "Window", .name = "Window", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "document-picture-in-picture.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "DocumentPictureInPicture/operation/requestWindow/82cca3c6be3745290036cb88", .name = "requestWindow", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestWindow\",\"static\":false,\"special\":[],\"type\":\"Promise<Window>\",\"returnType\":\"Promise<Window>\",\"arguments\":[{\"type\":\"DocumentPictureInPictureOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Window", .kind = .interface, .native_kind = .reference, .idl = "Window", .name = "Window", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Window", .kind = .interface, .native_kind = .reference, .idl = "Window", .name = "Window", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/DocumentPictureInPictureOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "DocumentPictureInPictureOptions", .name = "DocumentPictureInPictureOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "document-picture-in-picture.idl", .source_line = 14, .structural_status = .integrated }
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
