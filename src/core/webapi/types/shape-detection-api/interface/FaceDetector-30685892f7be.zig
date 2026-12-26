// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: shape-detection-api.idl:8
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FaceDetector",
    .name = "FaceDetector",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "shape-detection-api.idl",
    .source_line = 8,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FaceDetector/constructor/constructor/366cb1079bc6d8aec5657ed8", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"FaceDetectorOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "faceDetectorOptions", .type = .{ .id = "webref/dictionary/FaceDetectorOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "FaceDetectorOptions", .name = "FaceDetectorOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "FaceDetector/operation/detect/361e52c6ac9f74a62d77fb36", .name = "detect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"detect\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<DetectedFace>>\",\"returnType\":\"Promise<sequence<DetectedFace>>\",\"arguments\":[{\"type\":\"ImageBitmapSource\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{ .{ .name = "image", .type = .{ .id = "webref/typedef/ImageBitmapSource", .kind = .typedef, .native_kind = .typedef, .idl = "ImageBitmapSource", .name = "ImageBitmapSource", .nullable = false, .target = &.{ .id = "union/502c63500b627b943bf324a9", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 10, .structural_status = .integrated }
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
