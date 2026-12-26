// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: dom.idl:39
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/EventInit",
    .name = "EventInit",
    .kind = .dictionary,
    .specification = "DOM",
    .source_file = "dom.idl",
    .source_line = 39,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/EventInit/dictionary-member/bubbles/8bbca55cbf0a38a9abfdae87", .name = "bubbles", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"bubbles\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "dom.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/EventInit/dictionary-member/cancelable/b11cdfad241ba2191e3ccb02", .name = "cancelable", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"cancelable\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "dom.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/EventInit/dictionary-member/composed/90f73acf6ad1507eb15e2598", .name = "composed", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"composed\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "dom.idl", .source_line = 42, .structural_status = .integrated }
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
