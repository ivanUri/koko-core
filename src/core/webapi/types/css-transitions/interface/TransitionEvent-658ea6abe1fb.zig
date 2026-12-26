// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-transitions.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/TransitionEvent",
    .name = "TransitionEvent",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-transitions.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "TransitionEvent/attribute/animation/f91fe58b063f973da3f668dd", .name = "animation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animation\",\"static\":false,\"special\":[],\"type\":\"CSSTransition?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSTransition", .kind = .interface, .native_kind = .reference, .idl = "CSSTransition", .name = "CSSTransition", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-transitions-2.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "TransitionEvent/attribute/elapsedTime/f5ebba6bd9105319cbd6ae53", .name = "elapsedTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"elapsedTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-transitions.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "TransitionEvent/attribute/propertyName/ebc596aba4da02ab8adaa9d8", .name = "propertyName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"propertyName\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-transitions.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "TransitionEvent/attribute/pseudoElement/07956b92aef97ac4818673fd", .name = "pseudoElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pseudoElement\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-transitions.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "TransitionEvent/constructor/constructor/f975ffdc32fc994fcdfb2a3e", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"TransitionEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "transitionEventInitDict", .type = .{ .id = "webref/dictionary/TransitionEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "TransitionEventInit", .name = "TransitionEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-transitions.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
