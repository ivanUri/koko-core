// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: streams.idl:27
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ReadableStreamGetReaderOptions",
    .name = "ReadableStreamGetReaderOptions",
    .kind = .dictionary,
    .specification = "STREAMS",
    .source_file = "streams.idl",
    .source_line = 27,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/ReadableStreamGetReaderOptions/dictionary-member/mode/be59e47846a4e4bc74a24cb9", .name = "mode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"mode\",\"static\":false,\"special\":[],\"type\":\"ReadableStreamReaderMode\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ReadableStreamReaderMode", .kind = .@"enum", .native_kind = .@"enum", .idl = "ReadableStreamReaderMode", .name = "ReadableStreamReaderMode", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "streams.idl", .source_line = 28, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
