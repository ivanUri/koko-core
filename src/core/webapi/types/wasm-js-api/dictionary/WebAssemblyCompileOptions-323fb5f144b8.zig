// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wasm-js-api.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WebAssemblyCompileOptions",
    .name = "WebAssemblyCompileOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "wasm-js-api.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/WebAssemblyCompileOptions/dictionary-member/builtins/b4f13a1f7ce824bcd68ebc77", .name = "builtins", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"builtins\",\"static\":false,\"special\":[],\"type\":\"sequence<USVString>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "[]", .source_file = "wasm-js-api.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WebAssemblyCompileOptions/dictionary-member/importedStringConstants/a98547adf90cca77c44d3a38", .name = "importedStringConstants", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"importedStringConstants\",\"static\":false,\"special\":[],\"type\":\"USVString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "wasm-js-api.idl", .source_line = 12, .structural_status = .integrated }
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
