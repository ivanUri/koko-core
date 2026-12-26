// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: js-self-profiling.idl:17
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ProfilerTrace",
    .name = "ProfilerTrace",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "js-self-profiling.idl",
    .source_line = 17,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ProfilerTrace/dictionary-member/frames/5ce03c932ab6842e3ad567d4", .name = "frames", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frames\",\"static\":false,\"special\":[],\"type\":\"sequence<ProfilerFrame>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ProfilerFrame", .kind = .dictionary, .native_kind = .dictionary, .idl = "ProfilerFrame", .name = "ProfilerFrame", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 19, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProfilerTrace/dictionary-member/resources/a2ee7c200cb83901b860be53", .name = "resources", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"resources\",\"static\":false,\"special\":[],\"type\":\"sequence<ProfilerResource>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/typedef/ProfilerResource", .kind = .typedef, .native_kind = .typedef, .idl = "ProfilerResource", .name = "ProfilerResource", .nullable = false, .target = &.{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false } } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 18, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProfilerTrace/dictionary-member/samples/cc7c68f99cfc967dd5cf8d76", .name = "samples", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"samples\",\"static\":false,\"special\":[],\"type\":\"sequence<ProfilerSample>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ProfilerSample", .kind = .dictionary, .native_kind = .dictionary, .idl = "ProfilerSample", .name = "ProfilerSample", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProfilerTrace/dictionary-member/stacks/88168baa4ab94c483095955d", .name = "stacks", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"stacks\",\"static\":false,\"special\":[],\"type\":\"sequence<ProfilerStack>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ProfilerStack", .kind = .dictionary, .native_kind = .dictionary, .idl = "ProfilerStack", .name = "ProfilerStack", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "js-self-profiling.idl", .source_line = 20, .structural_status = .integrated }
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
