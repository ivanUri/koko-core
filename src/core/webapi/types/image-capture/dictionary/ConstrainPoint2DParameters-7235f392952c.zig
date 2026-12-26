// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: image-capture.idl:143
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ConstrainPoint2DParameters",
    .name = "ConstrainPoint2DParameters",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "image-capture.idl",
    .source_line = 143,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ConstrainPoint2DParameters/dictionary-member/exact/24e3f95e61fa203056957b1c", .name = "exact", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"exact\",\"static\":false,\"special\":[],\"type\":\"sequence<Point2D>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/Point2D", .kind = .dictionary, .native_kind = .dictionary, .idl = "Point2D", .name = "Point2D", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 144, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ConstrainPoint2DParameters/dictionary-member/ideal/d903a974c6fec8b0534981a7", .name = "ideal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"ideal\",\"static\":false,\"special\":[],\"type\":\"sequence<Point2D>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/Point2D", .kind = .dictionary, .native_kind = .dictionary, .idl = "Point2D", .name = "Point2D", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 145, .structural_status = .integrated }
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
