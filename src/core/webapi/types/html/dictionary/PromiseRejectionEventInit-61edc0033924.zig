// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2230
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PromiseRejectionEventInit",
    .name = "PromiseRejectionEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2230,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PromiseRejectionEventInit/dictionary-member/promise/b25990912e089220d375e58e", .name = "promise", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"promise\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2231, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PromiseRejectionEventInit/dictionary-member/reason/f40036c85920c179737f1922", .name = "reason", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reason\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2232, .structural_status = .integrated }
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
