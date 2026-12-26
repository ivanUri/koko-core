// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: wasm-js-api.idl:131
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TagType",
    .name = "TagType",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "wasm-js-api.idl",
    .source_line = 131,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/TagType/dictionary-member/parameters/e983866d5c623350df434db2", .name = "parameters", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"parameters\",\"static\":false,\"special\":[],\"type\":\"sequence<ValueType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{.{ .id = "webref/enum/ValueType", .kind = .@"enum", .native_kind = .@"enum", .idl = "ValueType", .name = "ValueType", .nullable = false }} }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "wasm-js-api.idl", .source_line = 132, .structural_status = .integrated }},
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
