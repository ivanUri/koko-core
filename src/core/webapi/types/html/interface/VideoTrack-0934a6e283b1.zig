// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:676
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/VideoTrack",
    .name = "VideoTrack",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 676,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "VideoTrack/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 677, .structural_status = .integrated },
        structural.Member{ .id = "VideoTrack/attribute/kind/4c3c12b67519c07c1b71c77e", .name = "kind", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"kind\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 678, .structural_status = .integrated },
        structural.Member{ .id = "VideoTrack/attribute/label/62b25ff41e7d5e22befa3923", .name = "label", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 679, .structural_status = .integrated },
        structural.Member{ .id = "VideoTrack/attribute/language/e5c0853ea044866542fb8afc", .name = "language", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"language\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 680, .structural_status = .integrated },
        structural.Member{ .id = "VideoTrack/attribute/selected/03d507705ad5d1cc3ffe6222", .name = "selected", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selected\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 681, .structural_status = .integrated },
        structural.Member{ .id = "VideoTrack/attribute/sourceBuffer/a97be96c43077f475975238e", .name = "sourceBuffer", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sourceBuffer\",\"static\":false,\"special\":[],\"type\":\"SourceBuffer?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SourceBuffer", .kind = .interface, .native_kind = .reference, .idl = "SourceBuffer", .name = "SourceBuffer", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-source.idl", .source_line = 117, .structural_status = .integrated }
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
