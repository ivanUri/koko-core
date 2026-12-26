// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: file-system-access.idl:37
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/FilePickerAcceptType",
    .name = "FilePickerAcceptType",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "file-system-access.idl",
    .source_line = 37,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/FilePickerAcceptType/dictionary-member/description/180fea70779a507e842e6848", .name = "description", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"description\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "file-system-access.idl", .source_line = 38, .structural_status = .integrated },
        .{ .id = "dictionary/FilePickerAcceptType/unknown/accept/5dee8bc92d0d093ee386d359", .name = "accept", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"accept\",\"static\":false,\"special\":[],\"type\":\"record<USVString,(USVString or sequence<USVString>)>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .unknown, .native_kind = .reference, .idl = "", .name = "", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "file-system-access.idl", .source_line = 39, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
