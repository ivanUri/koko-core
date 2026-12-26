// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: FileAPI.idl:29
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BlobPropertyBag",
    .name = "BlobPropertyBag",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "FileAPI.idl",
    .source_line = 29,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/BlobPropertyBag/dictionary-member/endings/459d449713effe3720c9d288", .name = "endings", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"endings\",\"static\":false,\"special\":[],\"type\":\"EndingType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/EndingType", .kind = .@"enum", .native_kind = .@"enum", .idl = "EndingType", .name = "EndingType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"transparent\"", .source_file = "FileAPI.idl", .source_line = 31, .structural_status = .integrated }, structural.Member{ .id = "dictionary/BlobPropertyBag/dictionary-member/type/1883619bdf4fd9160939568b", .name = "type", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "FileAPI.idl", .source_line = 30, .structural_status = .integrated } },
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
