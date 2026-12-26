// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: handwriting-recognition.idl:96
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/HandwritingDrawingSegment",
    .name = "HandwritingDrawingSegment",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "handwriting-recognition.idl",
    .source_line = 96,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/HandwritingDrawingSegment/dictionary-member/beginPointIndex/140e8b9ad8c59b233ed9dee5", .name = "beginPointIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"beginPointIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 98, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingDrawingSegment/dictionary-member/endPointIndex/b04e6ddab40ec6e936d420b7", .name = "endPointIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"endPointIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 99, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/HandwritingDrawingSegment/dictionary-member/strokeIndex/c2ab54d95e09bcf08d7a4cbd", .name = "strokeIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"strokeIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "handwriting-recognition.idl", .source_line = 97, .structural_status = .integrated }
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
