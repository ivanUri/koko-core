// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRSystem",
    .name = "XRSystem",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 10,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRSystem/attribute/ondevicechange/ea39bd00d588f85ccd192597", .name = "ondevicechange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ondevicechange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "XRSystem/operation/isSessionSupported/b499301b80589ad7ad8d909d", .name = "isSessionSupported", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"isSessionSupported\",\"static\":false,\"special\":[],\"type\":\"Promise<boolean>\",\"returnType\":\"Promise<boolean>\",\"arguments\":[{\"type\":\"XRSessionMode\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .arguments = &.{ .{ .name = "mode", .type = .{ .id = "webref/enum/XRSessionMode", .kind = .enum, .native_kind = .enum, .idl = "XRSessionMode", .name = "XRSessionMode", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "XRSystem/operation/requestSession/8962972cd8521aad7b5d6009", .name = "requestSession", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestSession\",\"static\":false,\"special\":[],\"type\":\"Promise<XRSession>\",\"returnType\":\"Promise<XRSession>\",\"arguments\":[{\"type\":\"XRSessionMode\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"XRSessionInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/XRSession", .kind = .interface, .native_kind = .reference, .idl = "XRSession", .name = "XRSession", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/XRSession", .kind = .interface, .native_kind = .reference, .idl = "XRSession", .name = "XRSession", .nullable = false } } }, .arguments = &.{ .{ .name = "mode", .type = .{ .id = "webref/enum/XRSessionMode", .kind = .enum, .native_kind = .enum, .idl = "XRSessionMode", .name = "XRSessionMode", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "webref/dictionary/XRSessionInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRSessionInit", .name = "XRSessionInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr.idl", .source_line = 13, .structural_status = .integrated }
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
