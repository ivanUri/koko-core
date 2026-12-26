// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webmcp.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ModelContextTool",
    .name = "ModelContextTool",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webmcp.idl",
    .source_line = 22,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ModelContextTool/dictionary-member/annotations/58a46709d0c2545e26207e91", .name = "annotations", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"annotations\",\"static\":false,\"special\":[],\"type\":\"ToolAnnotations\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/ToolAnnotations", .kind = .dictionary, .native_kind = .dictionary, .idl = "ToolAnnotations", .name = "ToolAnnotations", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ModelContextTool/dictionary-member/description/180fea70779a507e842e6848", .name = "description", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"description\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ModelContextTool/dictionary-member/execute/620fa960d8d3648cf149d243", .name = "execute", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"execute\",\"static\":false,\"special\":[],\"type\":\"ToolExecuteCallback\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/callback/ToolExecuteCallback", .kind = .callback, .native_kind = .callback, .idl = "ToolExecuteCallback", .name = "ToolExecuteCallback", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ModelContextTool/dictionary-member/inputSchema/7b927c62d8dc431d5bb7c931", .name = "inputSchema", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputSchema\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ModelContextTool/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ModelContextTool/dictionary-member/outputSchema/cc94085d158a487a7ec740b9", .name = "outputSchema", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputSchema\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ModelContextTool/dictionary-member/title/510bceda07b4fed00d59dae3", .name = "title", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"title\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webmcp.idl", .source_line = 26, .structural_status = .integrated }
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
