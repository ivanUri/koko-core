// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webmidi.idl:28
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MIDIAccess",
    .name = "MIDIAccess",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webmidi.idl",
    .source_line = 28,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = true,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MIDIAccess/attribute/inputs/d902f5efe9ab76f9ac6cd566", .name = "inputs", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inputs\",\"static\":false,\"special\":[],\"type\":\"MIDIInputMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MIDIInputMap", .kind = .interface, .native_kind = .reference, .idl = "MIDIInputMap", .name = "MIDIInputMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmidi.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "MIDIAccess/attribute/onstatechange/da9e82ebc30423ab3ab3e129", .name = "onstatechange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onstatechange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmidi.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "MIDIAccess/attribute/outputs/79d6cf26fdbd299b135804da", .name = "outputs", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"outputs\",\"static\":false,\"special\":[],\"type\":\"MIDIOutputMap\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MIDIOutputMap", .kind = .interface, .native_kind = .reference, .idl = "MIDIOutputMap", .name = "MIDIOutputMap", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmidi.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "MIDIAccess/attribute/sysexEnabled/c3a7432f6e65d92ea6be830c", .name = "sysexEnabled", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sysexEnabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmidi.idl", .source_line = 32, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
