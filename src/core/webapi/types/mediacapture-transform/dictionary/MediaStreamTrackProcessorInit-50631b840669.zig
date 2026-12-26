// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-transform.idl:20
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaStreamTrackProcessorInit",
    .name = "MediaStreamTrackProcessorInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediacapture-transform.idl",
    .source_line = 20,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/MediaStreamTrackProcessorInit/dictionary-member/maxBufferSize/ea63ae888c6f588f3cf2b882", .name = "maxBufferSize", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"maxBufferSize\",\"static\":false,\"special\":[],\"type\":\"unsigned short\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-transform.idl", .source_line = 22, .structural_status = .integrated },
        .{ .id = "dictionary/MediaStreamTrackProcessorInit/dictionary-member/track/8e1fd960a4254982ccdaeca2", .name = "track", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"track\",\"static\":false,\"special\":[],\"type\":\"MediaStreamTrackOrHandle\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "MediaStreamTrackOrHandle", .name = "MediaStreamTrackOrHandle", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-transform.idl", .source_line = 21, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
