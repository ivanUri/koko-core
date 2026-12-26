// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: file-system-access.idl:53
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SaveFilePickerOptions",
    .name = "SaveFilePickerOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "file-system-access.idl",
    .source_line = 53,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "FilePickerOptions",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/SaveFilePickerOptions/dictionary-member/suggestedName/af0daead2cefe6a67bb541d6", .name = "suggestedName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"suggestedName\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "file-system-access.idl", .source_line = 54, .structural_status = .integrated }},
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
