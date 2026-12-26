// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webmidi.idl:89
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MIDIConnectionEventInit",
    .name = "MIDIConnectionEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webmidi.idl",
    .source_line = 89,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/MIDIConnectionEventInit/dictionary-member/port/5954746c42d801a4708ea02e", .name = "port", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"port\",\"static\":false,\"special\":[],\"type\":\"MIDIPort\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MIDIPort", .kind = .interface, .native_kind = .reference, .idl = "MIDIPort", .name = "MIDIPort", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmidi.idl", .source_line = 90, .structural_status = .integrated }},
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
