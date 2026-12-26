// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:73
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SmartCardGetStatusChangeOptions",
    .name = "SmartCardGetStatusChangeOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 73,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/SmartCardGetStatusChangeOptions/dictionary-member/signal/bbb61b1e5f6dec914f223e3a", .name = "signal", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"signal\",\"static\":false,\"special\":[],\"type\":\"AbortSignal\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AbortSignal", .kind = .interface, .native_kind = .reference, .idl = "AbortSignal", .name = "AbortSignal", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/SmartCardGetStatusChangeOptions/dictionary-member/timeout/9f9bdc8e11c3b7f0d9d0c560", .name = "timeout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"timeout\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 74, .structural_status = .integrated }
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
