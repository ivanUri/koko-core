// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2071
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/NavigationInterceptOptions",
    .name = "NavigationInterceptOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2071,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/NavigationInterceptOptions/dictionary-member/focusReset/646a967d8765a3c22920bb4e", .name = "focusReset", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"focusReset\",\"static\":false,\"special\":[],\"type\":\"NavigationFocusReset\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/NavigationFocusReset", .kind = .enum, .native_kind = .enum, .idl = "NavigationFocusReset", .name = "NavigationFocusReset", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2074, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NavigationInterceptOptions/dictionary-member/handler/72d9cbde964b5b613d3e00f1", .name = "handler", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"handler\",\"static\":false,\"special\":[],\"type\":\"NavigationInterceptHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/NavigationInterceptHandler", .kind = .callback, .native_kind = .callback, .idl = "NavigationInterceptHandler", .name = "NavigationInterceptHandler", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2073, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NavigationInterceptOptions/dictionary-member/precommitHandler/e8abb662598d16ff42638008", .name = "precommitHandler", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"precommitHandler\",\"static\":false,\"special\":[],\"type\":\"NavigationPrecommitHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/callback/NavigationPrecommitHandler", .kind = .callback, .native_kind = .callback, .idl = "NavigationPrecommitHandler", .name = "NavigationPrecommitHandler", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2072, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/NavigationInterceptOptions/dictionary-member/scroll/0f04885ecfdfcafa9d761d9e", .name = "scroll", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"scroll\",\"static\":false,\"special\":[],\"type\":\"NavigationScrollBehavior\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/NavigationScrollBehavior", .kind = .enum, .native_kind = .enum, .idl = "NavigationScrollBehavior", .name = "NavigationScrollBehavior", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2075, .structural_status = .integrated }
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
