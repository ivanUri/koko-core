// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-region.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/BrowserCaptureMediaStreamTrack",
    .name = "BrowserCaptureMediaStreamTrack",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediacapture-region.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "MediaStreamTrack",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "BrowserCaptureMediaStreamTrack/operation/clone/a53f02e95554c01caf5f53b6", .name = "clone", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"clone\",\"static\":false,\"special\":[],\"type\":\"BrowserCaptureMediaStreamTrack\",\"returnType\":\"BrowserCaptureMediaStreamTrack\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/BrowserCaptureMediaStreamTrack", .kind = .interface, .native_kind = .reference, .idl = "BrowserCaptureMediaStreamTrack", .name = "BrowserCaptureMediaStreamTrack", .nullable = false }, .return_type = .{ .id = "webref/interface/BrowserCaptureMediaStreamTrack", .kind = .interface, .native_kind = .reference, .idl = "BrowserCaptureMediaStreamTrack", .name = "BrowserCaptureMediaStreamTrack", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-region.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "BrowserCaptureMediaStreamTrack/operation/cropTo/0e2bd32cb4f4fd75c511553f", .name = "cropTo", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"cropTo\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"CropTarget?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "cropTarget", .type = .{ .id = "webref/interface/CropTarget", .kind = .interface, .native_kind = .reference, .idl = "CropTarget", .name = "CropTarget", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "mediacapture-region.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "BrowserCaptureMediaStreamTrack/operation/restrictTo/61049c29d4f97280619bb66c", .name = "restrictTo", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"restrictTo\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"RestrictionTarget?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{ .{ .name = "RestrictionTarget", .type = .{ .id = "webref/interface/RestrictionTarget", .kind = .interface, .native_kind = .reference, .idl = "RestrictionTarget", .name = "RestrictionTarget", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "element-capture.idl", .source_line = 13, .structural_status = .integrated }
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
