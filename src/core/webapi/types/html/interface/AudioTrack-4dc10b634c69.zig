// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:655
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AudioTrack",
    .name = "AudioTrack",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 655,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AudioTrack/attribute/enabled/228feb4ed5d05acf53e0673e", .name = "enabled", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"enabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 660, .structural_status = .integrated },
        structural.Member{ .id = "AudioTrack/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 656, .structural_status = .integrated },
        structural.Member{ .id = "AudioTrack/attribute/kind/4c3c12b67519c07c1b71c77e", .name = "kind", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"kind\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 657, .structural_status = .integrated },
        structural.Member{ .id = "AudioTrack/attribute/label/62b25ff41e7d5e22befa3923", .name = "label", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 658, .structural_status = .integrated },
        structural.Member{ .id = "AudioTrack/attribute/language/e5c0853ea044866542fb8afc", .name = "language", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"language\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 659, .structural_status = .integrated },
        structural.Member{ .id = "AudioTrack/attribute/sourceBuffer/a97be96c43077f475975238e", .name = "sourceBuffer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sourceBuffer\",\"static\":false,\"special\":[],\"type\":\"SourceBuffer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SourceBuffer", .kind = .interface, .native_kind = .reference, .idl = "SourceBuffer", .name = "SourceBuffer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 112, .structural_status = .integrated }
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
