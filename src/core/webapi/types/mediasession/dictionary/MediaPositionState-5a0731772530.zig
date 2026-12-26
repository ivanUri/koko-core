// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediasession.idl:99
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaPositionState",
    .name = "MediaPositionState",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediasession.idl",
    .source_line = 99,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaPositionState/dictionary-member/duration/371eae08e149e4be42660f7b", .name = "duration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"duration\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 100, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaPositionState/dictionary-member/playbackRate/22c3922f8bb0c73181ff09c3", .name = "playbackRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"playbackRate\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 101, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaPositionState/dictionary-member/position/00e0d0636c459a2393a4f99b", .name = "position", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"position\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediasession.idl", .source_line = 102, .structural_status = .integrated }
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
