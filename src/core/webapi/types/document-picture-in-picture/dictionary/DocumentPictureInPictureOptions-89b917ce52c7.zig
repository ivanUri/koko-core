// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: document-picture-in-picture.idl:20
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DocumentPictureInPictureOptions",
    .name = "DocumentPictureInPictureOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "document-picture-in-picture.idl",
    .source_line = 20,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DocumentPictureInPictureOptions/dictionary-member/disallowReturnToOpener/18193baedf312c01f7264084", .name = "disallowReturnToOpener", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"disallowReturnToOpener\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "document-picture-in-picture.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DocumentPictureInPictureOptions/dictionary-member/height/a7cc8420b1a8ec2a89410e71", .name = "height", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "document-picture-in-picture.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DocumentPictureInPictureOptions/dictionary-member/preferInitialWindowPlacement/25266ee22e3ac9be82bfb708", .name = "preferInitialWindowPlacement", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"preferInitialWindowPlacement\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "document-picture-in-picture.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DocumentPictureInPictureOptions/dictionary-member/width/a57400e53df25c420a1c6cfb", .name = "width", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "document-picture-in-picture.idl", .source_line = 21, .structural_status = .integrated }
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
