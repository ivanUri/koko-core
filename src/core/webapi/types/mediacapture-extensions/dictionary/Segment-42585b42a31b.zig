// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-extensions.idl:138
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/Segment",
    .name = "Segment",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediacapture-extensions.idl",
    .source_line = 138,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/Segment/dictionary-member/boundingBox/af2b80ddb2b2d7beac30ec02", .name = "boundingBox", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"boundingBox\",\"static\":false,\"special\":[],\"type\":\"DOMRectInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DOMRectInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DOMRectInit", .name = "DOMRectInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 144, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Segment/dictionary-member/centerPoint/d469cd5969e2d1a72d22b3db", .name = "centerPoint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"centerPoint\",\"static\":false,\"special\":[],\"type\":\"Point2D\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/Point2D", .kind = .dictionary, .native_kind = .dictionary, .idl = "Point2D", .name = "Point2D", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 143, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Segment/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 140, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Segment/dictionary-member/partOf/197a95b6bba63c0bf4f62f0e", .name = "partOf", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"partOf\",\"static\":false,\"special\":[],\"type\":\"long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/long", .kind = .builtin, .native_kind = .i32, .idl = "long", .name = "long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 141, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Segment/dictionary-member/probability/429c8cd123932d3266140089", .name = "probability", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"probability\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 142, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/Segment/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"SegmentType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/SegmentType", .kind = .enum, .native_kind = .enum, .idl = "SegmentType", .name = "SegmentType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-extensions.idl", .source_line = 139, .structural_status = .integrated }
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
