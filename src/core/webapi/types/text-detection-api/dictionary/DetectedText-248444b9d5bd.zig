// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: text-detection-api.idl:25
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DetectedText",
    .name = "DetectedText",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "text-detection-api.idl",
    .source_line = 25,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DetectedText/dictionary-member/boundingBox/af2b80ddb2b2d7beac30ec02", .name = "boundingBox", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"boundingBox\",\"static\":false,\"special\":[],\"type\":\"DOMRectReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/DOMRectReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMRectReadOnly", .name = "DOMRectReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "text-detection-api.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DetectedText/dictionary-member/cornerPoints/2478931b155dc046a4b8bfa0", .name = "cornerPoints", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"cornerPoints\",\"static\":false,\"special\":[],\"type\":\"sequence<Point2D>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/Point2D", .kind = .dictionary, .native_kind = .dictionary, .idl = "Point2D", .name = "Point2D", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "text-detection-api.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DetectedText/dictionary-member/rawValue/63d0518e9ff09f0a7cf58fef", .name = "rawValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rawValue\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "text-detection-api.idl", .source_line = 27, .structural_status = .integrated }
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
