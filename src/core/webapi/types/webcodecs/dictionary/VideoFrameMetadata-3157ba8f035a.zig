// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:388
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/VideoFrameMetadata",
    .name = "VideoFrameMetadata",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 388,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/VideoFrameMetadata/dictionary-member/backgroundBlur/b4a773fdeb33f886f71591aa", .name = "backgroundBlur", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"backgroundBlur\",\"static\":false,\"special\":[],\"type\":\"BackgroundBlur\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/BackgroundBlur", .kind = .dictionary, .native_kind = .dictionary, .idl = "BackgroundBlur", .name = "BackgroundBlur", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 178, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameMetadata/dictionary-member/backgroundSegmentationMask/fad8669c336b9b5de8accb15", .name = "backgroundSegmentationMask", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"backgroundSegmentationMask\",\"static\":false,\"special\":[],\"type\":\"ImageBitmap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ImageBitmap", .kind = .interface, .native_kind = .reference, .idl = "ImageBitmap", .name = "ImageBitmap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 212, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/VideoFrameMetadata/dictionary-member/segments/5938e978ddb8a91a8d9e84f6", .name = "segments", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"segments\",\"static\":false,\"special\":[],\"type\":\"sequence<Segment>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/Segment", .kind = .dictionary, .native_kind = .dictionary, .idl = "Segment", .name = "Segment", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 135, .structural_status = .integrated }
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
