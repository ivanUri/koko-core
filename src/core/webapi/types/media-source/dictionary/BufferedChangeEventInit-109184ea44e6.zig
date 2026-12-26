// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-source.idl:100
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BufferedChangeEventInit",
    .name = "BufferedChangeEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "media-source.idl",
    .source_line = 100,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/BufferedChangeEventInit/dictionary-member/addedRanges/baf09691ce82d42ab0f66406", .name = "addedRanges", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"addedRanges\",\"static\":false,\"special\":[],\"type\":\"TimeRanges\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/TimeRanges", .kind = .interface, .native_kind = .reference, .idl = "TimeRanges", .name = "TimeRanges", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 101, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/BufferedChangeEventInit/dictionary-member/removedRanges/870fc4cedfb2405aa407c37c", .name = "removedRanges", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"removedRanges\",\"static\":false,\"special\":[],\"type\":\"TimeRanges\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/TimeRanges", .kind = .interface, .native_kind = .reference, .idl = "TimeRanges", .name = "TimeRanges", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 102, .structural_status = .integrated }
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
