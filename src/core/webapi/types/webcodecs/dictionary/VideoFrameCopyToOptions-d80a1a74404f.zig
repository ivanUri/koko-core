// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:392
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/VideoFrameCopyToOptions",
    .name = "VideoFrameCopyToOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 392,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/VideoFrameCopyToOptions/dictionary-member/colorSpace/b3a88146d26fa24fe6ab995f", .name = "colorSpace", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorSpace\",\"static\":false,\"special\":[],\"type\":\"PredefinedColorSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PredefinedColorSpace", .kind = .enum, .native_kind = .enum, .idl = "PredefinedColorSpace", .name = "PredefinedColorSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 396, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameCopyToOptions/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"VideoPixelFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/VideoPixelFormat", .kind = .enum, .native_kind = .enum, .idl = "VideoPixelFormat", .name = "VideoPixelFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 395, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameCopyToOptions/dictionary-member/layout/6c415a0ae3b995d4c6974dcd", .name = "layout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"layout\",\"static\":false,\"special\":[],\"type\":\"sequence<PlaneLayout>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/PlaneLayout", .kind = .dictionary, .native_kind = .dictionary, .idl = "PlaneLayout", .name = "PlaneLayout", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 394, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameCopyToOptions/dictionary-member/rect/0705ea0383e304ee57ad0c9c", .name = "rect", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rect\",\"static\":false,\"special\":[],\"type\":\"DOMRectInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DOMRectInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMRectInit", .name = "DOMRectInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 393, .structural_status = .integrated }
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
