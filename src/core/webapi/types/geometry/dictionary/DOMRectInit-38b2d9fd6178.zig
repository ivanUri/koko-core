// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: geometry.idl:81
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DOMRectInit",
    .name = "DOMRectInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "geometry.idl",
    .source_line = 81,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DOMRectInit/dictionary-member/height/a7cc8420b1a8ec2a89410e71", .name = "height", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "geometry.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DOMRectInit/dictionary-member/width/a57400e53df25c420a1c6cfb", .name = "width", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "geometry.idl", .source_line = 84, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DOMRectInit/dictionary-member/x/6d8bdffa0f7d0f471f7e9994", .name = "x", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "geometry.idl", .source_line = 82, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DOMRectInit/dictionary-member/y/8b4210c5a6c0cf57528fe68c", .name = "y", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"unrestricted double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "geometry.idl", .source_line = 83, .structural_status = .integrated }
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
