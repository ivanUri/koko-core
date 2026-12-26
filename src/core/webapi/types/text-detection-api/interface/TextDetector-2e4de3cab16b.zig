// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: text-detection-api.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TextDetector",
    .name = "TextDetector",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "text-detection-api.idl",
    .source_line = 18,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "TextDetector/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "text-detection-api.idl", .source_line = 19, .structural_status = .integrated },
        .{ .id = "TextDetector/operation/availability/1822dad68874532ebdf03d0a", .name = "availability", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"availability\",\"static\":true,\"special\":[],\"type\":\"Promise<Availability>\",\"returnType\":\"Promise<Availability>\",\"arguments\":[{\"type\":\"TextDetectorOptions\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "Availability", .name = "Availability", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .enum, .native_kind = .enum, .idl = "Availability", .name = "Availability", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "TextDetectorOptions", .name = "TextDetectorOptions", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "text-detection-api.idl", .source_line = 20, .structural_status = .integrated },
        .{ .id = "TextDetector/operation/create/a170a20049981d42ca58c018", .name = "create", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"create\",\"static\":true,\"special\":[],\"type\":\"Promise<TextDetector>\",\"returnType\":\"Promise<TextDetector>\",\"arguments\":[{\"type\":\"TextDetectorCreateOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = true, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "TextDetector", .name = "TextDetector", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "TextDetector", .name = "TextDetector", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "TextDetectorCreateOptions", .name = "TextDetectorCreateOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "text-detection-api.idl", .source_line = 21, .structural_status = .integrated },
        .{ .id = "TextDetector/operation/detect/361e52c6ac9f74a62d77fb36", .name = "detect", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"detect\",\"static\":false,\"special\":[],\"type\":\"Promise<sequence<DetectedText>>\",\"returnType\":\"Promise<sequence<DetectedText>>\",\"arguments\":[{\"type\":\"ImageBitmapSource\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .return_type = .{ .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .arguments = &.{ .{ .name = "image", .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "ImageBitmapSource", .name = "ImageBitmapSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "text-detection-api.idl", .source_line = 22, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
