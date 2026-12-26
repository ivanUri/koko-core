// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediasession.idl:105
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaSessionActionDetails",
    .name = "MediaSessionActionDetails",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediasession.idl",
    .source_line = 105,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaSessionActionDetails/dictionary-member/action/d59b4ee948ad9815da8d12df", .name = "action", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"action\",\"static\":false,\"special\":[],\"type\":\"MediaSessionAction\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/MediaSessionAction", .kind = .enum, .native_kind = .enum, .idl = "MediaSessionAction", .name = "MediaSessionAction", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 106, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaSessionActionDetails/dictionary-member/enterPictureInPictureReason/3bab6151afb5a34b207c751a", .name = "enterPictureInPictureReason", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"enterPictureInPictureReason\",\"static\":false,\"special\":[],\"type\":\"MediaSessionEnterPictureInPictureReason\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MediaSessionEnterPictureInPictureReason", .kind = .enum, .native_kind = .enum, .idl = "MediaSessionEnterPictureInPictureReason", .name = "MediaSessionEnterPictureInPictureReason", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 111, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaSessionActionDetails/dictionary-member/fastSeek/bd0fd9332a5ea0cb533ecfb2", .name = "fastSeek", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fastSeek\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 109, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaSessionActionDetails/dictionary-member/isActivating/1a282e2a071d3042c308aa38", .name = "isActivating", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"isActivating\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 110, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaSessionActionDetails/dictionary-member/seekOffset/0bbfaffffe12f85005979deb", .name = "seekOffset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"seekOffset\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 107, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaSessionActionDetails/dictionary-member/seekTime/dbd50ea8a77869317b35116b", .name = "seekTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"seekTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 108, .structural_status = .integrated }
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
