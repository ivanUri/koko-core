// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: edit-context.idl:89
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CharacterBoundsUpdateEventInit",
    .name = "CharacterBoundsUpdateEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "edit-context.idl",
    .source_line = 89,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CharacterBoundsUpdateEventInit/dictionary-member/rangeEnd/bfb9bdb2a111c7dc773db621", .name = "rangeEnd", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rangeEnd\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "edit-context.idl", .source_line = 91, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CharacterBoundsUpdateEventInit/dictionary-member/rangeStart/9b83b6c071fb738e70cf262e", .name = "rangeStart", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rangeStart\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "edit-context.idl", .source_line = 90, .structural_status = .integrated }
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
