// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webaudio.idl:447
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/IIRFilterOptions",
    .name = "IIRFilterOptions",
    .kind = .dictionary,
    .specification = "WEB_AUDIO",
    .source_file = "webaudio.idl",
    .source_line = 447,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "AudioNodeOptions",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/IIRFilterOptions/dictionary-member/feedback/5fde06e24aaa8161a7555290", .name = "feedback", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"feedback\",\"static\":false,\"special\":[],\"type\":\"sequence<double>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 449, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/IIRFilterOptions/dictionary-member/feedforward/8ba903d1496aea9c3bbeee7a", .name = "feedforward", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"feedforward\",\"static\":false,\"special\":[],\"type\":\"sequence<double>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webaudio.idl", .source_line = 448, .structural_status = .integrated }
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
