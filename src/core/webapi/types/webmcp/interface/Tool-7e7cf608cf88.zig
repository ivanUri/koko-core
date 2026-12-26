// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webmcp.idl:61
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/Tool",
    .name = "Tool",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webmcp.idl",
    .source_line = 61,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "Tool/attribute/annotations/7b4b2cc7efad14fc1b8158d6", .name = "annotations", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"annotations\",\"static\":false,\"special\":[],\"type\":\"object?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 72, .structural_status = .integrated },
        structural.Member{ .id = "Tool/attribute/description/c486ca7d06b638ae32aff819", .name = "description", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"description\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 67, .structural_status = .integrated },
        structural.Member{ .id = "Tool/attribute/inputSchema/abe8c2d8eccb1d025f4d45bc", .name = "inputSchema", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inputSchema\",\"static\":false,\"special\":[],\"type\":\"object?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 68, .structural_status = .integrated },
        structural.Member{ .id = "Tool/attribute/name/369655be3a28402ad5f03890", .name = "name", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "Tool/attribute/origin/9d7a73d5f327225eca4b0022", .name = "origin", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"origin\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 71, .structural_status = .integrated },
        structural.Member{ .id = "Tool/attribute/outputSchema/fcf10dc5e9437c2bfab64112", .name = "outputSchema", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"outputSchema\",\"static\":false,\"special\":[],\"type\":\"object?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 69, .structural_status = .integrated },
        structural.Member{ .id = "Tool/attribute/source/7b0acc7872f99d5c18a4a47b", .name = "source", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"WindowProxy?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/WindowProxy", .kind = .external, .native_kind = .reference, .idl = "WindowProxy", .name = "WindowProxy", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 70, .structural_status = .integrated },
        structural.Member{ .id = "Tool/attribute/title/ef68f0916563152b148e9020", .name = "title", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"title\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 66, .structural_status = .integrated }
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
