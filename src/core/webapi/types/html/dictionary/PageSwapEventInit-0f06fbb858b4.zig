// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2155
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PageSwapEventInit",
    .name = "PageSwapEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2155,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PageSwapEventInit/dictionary-member/activation/8940b50e75f4fd7ab19690fc", .name = "activation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"activation\",\"static\":false,\"special\":[],\"type\":\"NavigationActivation?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/NavigationActivation", .kind = .interface, .native_kind = .reference, .idl = "NavigationActivation", .name = "NavigationActivation", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2156, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PageSwapEventInit/dictionary-member/viewTransition/0010a7e82c619a95d59c5eb4", .name = "viewTransition", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"viewTransition\",\"static\":false,\"special\":[],\"type\":\"ViewTransition?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/ViewTransition", .kind = .interface, .native_kind = .reference, .idl = "ViewTransition", .name = "ViewTransition", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "html.idl", .source_line = 2157, .structural_status = .integrated }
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
