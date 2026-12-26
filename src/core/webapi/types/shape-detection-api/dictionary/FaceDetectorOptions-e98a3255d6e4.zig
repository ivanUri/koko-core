// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: shape-detection-api.idl:13
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FaceDetectorOptions",
    .name = "FaceDetectorOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "shape-detection-api.idl",
    .source_line = 13,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/FaceDetectorOptions/dictionary-member/fastMode/571ef460f25ba02de0caded6", .name = "fastMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fastMode\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/FaceDetectorOptions/dictionary-member/maxDetectedFaces/c9a800208c899cf0622e59ea", .name = "maxDetectedFaces", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxDetectedFaces\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 14, .structural_status = .integrated }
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
