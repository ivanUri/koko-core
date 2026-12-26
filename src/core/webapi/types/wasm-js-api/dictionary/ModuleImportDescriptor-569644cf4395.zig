// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wasm-js-api.idl:51
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ModuleImportDescriptor",
    .name = "ModuleImportDescriptor",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "wasm-js-api.idl",
    .source_line = 51,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ModuleImportDescriptor/dictionary-member/kind/574c87151ab7ac8153cbc6d8", .name = "kind", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"kind\",\"static\":false,\"special\":[],\"type\":\"ImportExportKind\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/ImportExportKind", .kind = .enum, .native_kind = .enum, .idl = "ImportExportKind", .name = "ImportExportKind", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 54, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ModuleImportDescriptor/dictionary-member/module/bfda118e01d263b03390d74e", .name = "module", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"module\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ModuleImportDescriptor/dictionary-member/name/4d2fff7f377ba8c44a3286a5", .name = "name", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"name\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 53, .structural_status = .integrated }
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
