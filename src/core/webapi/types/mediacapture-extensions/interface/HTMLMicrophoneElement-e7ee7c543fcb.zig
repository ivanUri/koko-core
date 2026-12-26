// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-extensions.idl:229
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLMicrophoneElement",
    .name = "HTMLMicrophoneElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediacapture-extensions.idl",
    .source_line = 229,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "HTMLElement",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "HTMLMicrophoneElement/attribute/error/6981e73d8dbc424f29ce80fc", .name = "error", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"error\",\"static\":false,\"special\":[],\"type\":\"DOMException?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/DOMException", .kind = .interface, .native_kind = .reference, .idl = "DOMException", .name = "DOMException", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 233, .structural_status = .integrated },
        structural.Member{ .id = "HTMLMicrophoneElement/attribute/oncancel/2bcb9e453551381fb93c73fb", .name = "oncancel", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"oncancel\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 238, .structural_status = .integrated },
        structural.Member{ .id = "HTMLMicrophoneElement/attribute/onerror/63aa3ccd4ea524bd5609c68e", .name = "onerror", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onerror\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 237, .structural_status = .integrated },
        structural.Member{ .id = "HTMLMicrophoneElement/attribute/ontrack/68789297b6a91b5db7524b75", .name = "ontrack", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ontrack\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 236, .structural_status = .integrated },
        structural.Member{ .id = "HTMLMicrophoneElement/attribute/track/7d572f04ccf29ed9617e639a", .name = "track", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"track\",\"static\":false,\"special\":[],\"type\":\"MediaStreamTrack?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MediaStreamTrack", .kind = .interface, .native_kind = .reference, .idl = "MediaStreamTrack", .name = "MediaStreamTrack", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 232, .structural_status = .integrated },
        structural.Member{ .id = "HTMLMicrophoneElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 230, .structural_status = .integrated },
        structural.Member{ .id = "HTMLMicrophoneElement/operation/setConstraints/13b1b2546c2046f25a10af88", .name = "setConstraints", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setConstraints\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"MediaTrackConstraintSet\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "constraints", .type = .{ .id = "webref/dictionary/MediaTrackConstraintSet", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaTrackConstraintSet", .name = "MediaTrackConstraintSet", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 234, .structural_status = .integrated }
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
