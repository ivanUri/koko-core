// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRSessionInit",
    .name = "XRSessionInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 25,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRSessionInit/dictionary-member/depthSensing/1869c86e933881157f486a57", .name = "depthSensing", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthSensing\",\"static\":false,\"special\":[],\"type\":\"XRDepthStateInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/XRDepthStateInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRDepthStateInit", .name = "XRDepthStateInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRSessionInit/dictionary-member/domOverlay/04b10a7cc0a0c328a1226bea", .name = "domOverlay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"domOverlay\",\"static\":false,\"special\":[],\"type\":\"XRDOMOverlayInit?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/XRDOMOverlayInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRDOMOverlayInit", .name = "XRDOMOverlayInit", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-dom-overlays.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRSessionInit/dictionary-member/handTracking/cf210a30628eac956270c39e", .name = "handTracking", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"handTracking\",\"static\":false,\"special\":[],\"type\":\"XRHandTrackingStateInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/XRHandTrackingStateInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRHandTrackingStateInit", .name = "XRHandTrackingStateInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hand-input.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRSessionInit/dictionary-member/optionalFeatures/f2f289f6713314c902582308", .name = "optionalFeatures", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"optionalFeatures\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRSessionInit/dictionary-member/requiredFeatures/c1fb204120c5753f16c0ad57", .name = "requiredFeatures", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"requiredFeatures\",\"static\":false,\"special\":[],\"type\":\"sequence<DOMString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 26, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
