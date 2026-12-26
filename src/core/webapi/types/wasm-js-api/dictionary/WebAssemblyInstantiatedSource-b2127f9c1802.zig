// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wasm-js-api.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/WebAssemblyInstantiatedSource",
    .name = "WebAssemblyInstantiatedSource",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "wasm-js-api.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/WebAssemblyInstantiatedSource/dictionary-member/instance/3b67dbbfb05e75aaebffe45a", .name = "instance", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"instance\",\"static\":false,\"special\":[],\"type\":\"Instance\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/Instance", .kind = .interface, .native_kind = .reference, .idl = "Instance", .name = "Instance", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/WebAssemblyInstantiatedSource/dictionary-member/module/bfda118e01d263b03390d74e", .name = "module", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"module\",\"static\":false,\"special\":[],\"type\":\"Module\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/Module", .kind = .interface, .native_kind = .reference, .idl = "Module", .name = "Module", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 7, .structural_status = .integrated }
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
