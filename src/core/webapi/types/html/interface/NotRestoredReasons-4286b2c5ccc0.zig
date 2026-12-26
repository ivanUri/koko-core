// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2193
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NotRestoredReasons",
    .name = "NotRestoredReasons",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2193,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NotRestoredReasons/attribute/children/99672b4072737899e94f3f46", .name = "children", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"children\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<NotRestoredReasons>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = true, .children = &.{ .{ .id = "webref/interface/NotRestoredReasons", .kind = .interface, .native_kind = .reference, .idl = "NotRestoredReasons", .name = "NotRestoredReasons", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2199, .structural_status = .integrated },
        structural.Member{ .id = "NotRestoredReasons/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2195, .structural_status = .integrated },
        structural.Member{ .id = "NotRestoredReasons/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2196, .structural_status = .integrated },
        structural.Member{ .id = "NotRestoredReasons/attribute/reasons/83a050aef4ede884e1121591", .name = "reasons", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"reasons\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<NotRestoredReasonDetails>?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = true, .children = &.{ .{ .id = "webref/interface/NotRestoredReasonDetails", .kind = .interface, .native_kind = .reference, .idl = "NotRestoredReasonDetails", .name = "NotRestoredReasonDetails", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2198, .structural_status = .integrated },
        structural.Member{ .id = "NotRestoredReasons/attribute/src/406391fb7a432292493d8d46", .name = "src", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"src\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2194, .structural_status = .integrated },
        structural.Member{ .id = "NotRestoredReasons/attribute/url/069e7d79c88ceee88df76015", .name = "url", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2197, .structural_status = .integrated },
        structural.Member{ .id = "NotRestoredReasons/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2200, .structural_status = .integrated }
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
