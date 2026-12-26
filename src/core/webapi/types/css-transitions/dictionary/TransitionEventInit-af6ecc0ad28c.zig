// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-transitions.idl:14
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TransitionEventInit",
    .name = "TransitionEventInit",
    .kind = .dictionary,
    .specification = "CSSOM",
    .source_file = "css-transitions.idl",
    .source_line = 14,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TransitionEventInit/dictionary-member/animation/533a692e54ace31e1e5b81dd", .name = "animation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"animation\",\"static\":false,\"special\":[],\"type\":\"CSSTransition?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSTransition", .kind = .interface, .native_kind = .reference, .idl = "CSSTransition", .name = "CSSTransition", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "css-transitions-2.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TransitionEventInit/dictionary-member/elapsedTime/306083661400d24f6083c71b", .name = "elapsedTime", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"elapsedTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.0", .source_file = "css-transitions.idl", .source_line = 16, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TransitionEventInit/dictionary-member/propertyName/50d5528bc736669db2e64b43", .name = "propertyName", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"propertyName\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "css-transitions.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TransitionEventInit/dictionary-member/pseudoElement/09770a3b1613c4090d688bd7", .name = "pseudoElement", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"pseudoElement\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"\"", .source_file = "css-transitions.idl", .source_line = 17, .structural_status = .integrated }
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
