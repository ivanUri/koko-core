// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-capabilities.idl:112
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaCapabilities",
    .name = "MediaCapabilities",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "media-capabilities.idl",
    .source_line = 112,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaCapabilities/operation/decodingInfo/f01a2e1c389dbf3e2b73c91e", .name = "decodingInfo", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"decodingInfo\",\"static\":false,\"special\":[],\"type\":\"Promise<MediaCapabilitiesDecodingInfo>\",\"returnType\":\"Promise<MediaCapabilitiesDecodingInfo>\",\"arguments\":[{\"type\":\"MediaDecodingConfiguration\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaCapabilitiesDecodingInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaCapabilitiesDecodingInfo", .name = "MediaCapabilitiesDecodingInfo", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaCapabilitiesDecodingInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaCapabilitiesDecodingInfo", .name = "MediaCapabilitiesDecodingInfo", .nullable = false } } }, .arguments = &.{ .{ .name = "configuration", .type = .{ .id = "webref/dictionary/MediaDecodingConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaDecodingConfiguration", .name = "MediaDecodingConfiguration", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 113, .structural_status = .integrated },
        structural.Member{ .id = "MediaCapabilities/operation/encodingInfo/262dc14c32669567fc790070", .name = "encodingInfo", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"encodingInfo\",\"static\":false,\"special\":[],\"type\":\"Promise<MediaCapabilitiesEncodingInfo>\",\"returnType\":\"Promise<MediaCapabilitiesEncodingInfo>\",\"arguments\":[{\"type\":\"MediaEncodingConfiguration\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaCapabilitiesEncodingInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaCapabilitiesEncodingInfo", .name = "MediaCapabilitiesEncodingInfo", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/MediaCapabilitiesEncodingInfo", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaCapabilitiesEncodingInfo", .name = "MediaCapabilitiesEncodingInfo", .nullable = false } } }, .arguments = &.{ .{ .name = "configuration", .type = .{ .id = "webref/dictionary/MediaEncodingConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaEncodingConfiguration", .name = "MediaEncodingConfiguration", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 115, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/media-capabilities/MediaCapabilities.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
