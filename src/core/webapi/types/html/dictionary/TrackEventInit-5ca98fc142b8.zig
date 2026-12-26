// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:752
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TrackEventInit",
    .name = "TrackEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 752,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TrackEventInit/operation/anonymous/9e237a93d8a5b4fe4a142e6b", .name = "operation", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"(VideoTrack or AudioTrack or TextTrack)?track=\",\"returnType\":\"(VideoTrack or AudioTrack or TextTrack)?track=\",\"arguments\":[{\"type\":\"VideoTrack or AudioTrack or\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/(VideoTrack or AudioTrack or TextTrack)?track=", .kind = .external, .native_kind = .reference, .idl = "(VideoTrack or AudioTrack or TextTrack)?track=", .name = "(VideoTrack or AudioTrack or TextTrack)?track=", .nullable = false }, .return_type = .{ .id = "external/(VideoTrack or AudioTrack or TextTrack)?track=", .kind = .external, .native_kind = .reference, .idl = "(VideoTrack or AudioTrack or TextTrack)?track=", .name = "(VideoTrack or AudioTrack or TextTrack)?track=", .nullable = false }, .arguments = &.{ .{ .name = "TextTrack", .type = .{ .id = "external/VideoTrack or AudioTrack or", .kind = .external, .native_kind = .reference, .idl = "VideoTrack or AudioTrack or", .name = "VideoTrack or AudioTrack or", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "html.idl", .source_line = 753, .structural_status = .integrated }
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
