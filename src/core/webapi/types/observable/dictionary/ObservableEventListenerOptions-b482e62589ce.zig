// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: observable.idl:99
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ObservableEventListenerOptions",
    .name = "ObservableEventListenerOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "observable.idl",
    .source_line = 99,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ObservableEventListenerOptions/dictionary-member/capture/1a11a64e795b37b5b24e1ee3", .name = "capture", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"capture\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "observable.idl", .source_line = 100, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ObservableEventListenerOptions/dictionary-member/passive/4af5a39a8d01621b4e7b8e5b", .name = "passive", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"passive\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "observable.idl", .source_line = 101, .structural_status = .integrated }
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
