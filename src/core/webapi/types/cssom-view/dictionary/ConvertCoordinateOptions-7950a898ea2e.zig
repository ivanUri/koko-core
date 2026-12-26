// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cssom-view.idl:192
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ConvertCoordinateOptions",
    .name = "ConvertCoordinateOptions",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "cssom-view.idl",
    .source_line = 192,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/ConvertCoordinateOptions/dictionary-member/fromBox/1ece3a0b6fad4b5db06972b2", .name = "fromBox", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fromBox\",\"static\":false,\"special\":[],\"type\":\"CSSBoxType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CSSBoxType", .kind = .@"enum", .native_kind = .@"enum", .idl = "CSSBoxType", .name = "CSSBoxType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"border\"", .source_file = "cssom-view.idl", .source_line = 193, .structural_status = .integrated }, structural.Member{ .id = "dictionary/ConvertCoordinateOptions/dictionary-member/toBox/96f7f221ec95b9e806e01b3e", .name = "toBox", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"toBox\",\"static\":false,\"special\":[],\"type\":\"CSSBoxType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/CSSBoxType", .kind = .@"enum", .native_kind = .@"enum", .idl = "CSSBoxType", .name = "CSSBoxType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"border\"", .source_file = "cssom-view.idl", .source_line = 194, .structural_status = .integrated } },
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
