// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom-view.idl:115
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CheckVisibilityOptions",
    .name = "CheckVisibilityOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "cssom-view.idl",
    .source_line = 115,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CheckVisibilityOptions/dictionary-member/checkOpacity/cc22ff3eeee49effecc458df", .name = "checkOpacity", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"checkOpacity\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cssom-view.idl", .source_line = 116, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CheckVisibilityOptions/dictionary-member/checkVisibilityCSS/7708e5cc9f7bb3bc1540a2bf", .name = "checkVisibilityCSS", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"checkVisibilityCSS\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cssom-view.idl", .source_line = 117, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CheckVisibilityOptions/dictionary-member/contentVisibilityAuto/51152c4c63c78c33fc516e98", .name = "contentVisibilityAuto", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"contentVisibilityAuto\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cssom-view.idl", .source_line = 118, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CheckVisibilityOptions/dictionary-member/opacityProperty/c1662fa99819dc7e9f3147db", .name = "opacityProperty", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"opacityProperty\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cssom-view.idl", .source_line = 119, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CheckVisibilityOptions/dictionary-member/visibilityProperty/ecbc1c8bcb1362e79f29f950", .name = "visibilityProperty", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"visibilityProperty\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "cssom-view.idl", .source_line = 120, .structural_status = .integrated }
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
