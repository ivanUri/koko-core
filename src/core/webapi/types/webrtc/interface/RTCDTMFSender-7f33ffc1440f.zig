// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc.idl:568
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/RTCDTMFSender",
    .name = "RTCDTMFSender",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "webrtc.idl",
    .source_line = 568,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "RTCDTMFSender/attribute/canInsertDTMF/8d08b5ba48052328c9ff4dd1", .name = "canInsertDTMF", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"canInsertDTMF\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 571, .structural_status = .integrated },
        structural.Member{ .id = "RTCDTMFSender/attribute/ontonechange/617176e510c1463d45ab6ac9", .name = "ontonechange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ontonechange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 570, .structural_status = .integrated },
        structural.Member{ .id = "RTCDTMFSender/attribute/toneBuffer/db5f03843d8cd09af07dd73e", .name = "toneBuffer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"toneBuffer\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc.idl", .source_line = 572, .structural_status = .integrated },
        structural.Member{ .id = "RTCDTMFSender/operation/insertDTMF/f8c912fafc8ebbb26c748be6", .name = "insertDTMF", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"insertDTMF\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"unsigned long\",\"optional\":true,\"variadic\":false,\"default\":\"100\",\"extendedAttributes\":[]},{\"type\":\"unsigned long\",\"optional\":true,\"variadic\":false,\"default\":\"70\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "tones", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "duration", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = true, .variadic = false, .default_value = "100", .extended_attributes_json = "[]" }, .{ .name = "interToneGap", .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .optional = true, .variadic = false, .default_value = "70", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc.idl", .source_line = 569, .structural_status = .integrated }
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
