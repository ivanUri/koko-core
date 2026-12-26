// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: shape-detection-api.idl:47
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DetectedBarcode",
    .name = "DetectedBarcode",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "shape-detection-api.idl",
    .source_line = 47,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DetectedBarcode/dictionary-member/boundingBox/af2b80ddb2b2d7beac30ec02", .name = "boundingBox", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"boundingBox\",\"static\":false,\"special\":[],\"type\":\"DOMRectReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/DOMRectReadOnly", .kind = .interface, .native_kind = .reference, .idl = "DOMRectReadOnly", .name = "DOMRectReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DetectedBarcode/dictionary-member/cornerPoints/2478931b155dc046a4b8bfa0", .name = "cornerPoints", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"cornerPoints\",\"static\":false,\"special\":[],\"type\":\"sequence<Point2D>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/Point2D", .kind = .dictionary, .native_kind = .dictionary, .idl = "Point2D", .name = "Point2D", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 51, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DetectedBarcode/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"BarcodeFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/BarcodeFormat", .kind = .enum, .native_kind = .enum, .idl = "BarcodeFormat", .name = "BarcodeFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DetectedBarcode/dictionary-member/rawValue/63d0518e9ff09f0a7cf58fef", .name = "rawValue", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rawValue\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 49, .structural_status = .integrated }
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
