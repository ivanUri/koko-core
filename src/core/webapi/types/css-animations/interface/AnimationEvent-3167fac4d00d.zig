// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-animations.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AnimationEvent",
    .name = "AnimationEvent",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-animations.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "Event",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AnimationEvent/attribute/animation/f91fe58b063f973da3f668dd", .name = "animation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animation\",\"static\":false,\"special\":[],\"type\":\"CSSAnimation?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/CSSAnimation", .kind = .interface, .native_kind = .reference, .idl = "CSSAnimation", .name = "CSSAnimation", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-animations-2.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "AnimationEvent/attribute/animationName/b81953f659417b8499be7426", .name = "animationName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animationName\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-animations.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "AnimationEvent/attribute/elapsedTime/f5ebba6bd9105319cbd6ae53", .name = "elapsedTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"elapsedTime\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-animations.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "AnimationEvent/attribute/pseudoElement/07956b92aef97ac4818673fd", .name = "pseudoElement", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pseudoElement\",\"static\":false,\"special\":[],\"type\":\"CSSOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-animations.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "AnimationEvent/constructor/constructor/2b967a10c8853ca1d7b37615", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"CSSOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"AnimationEventInit\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "type", .type = .{ .id = "external/CSSOMString", .kind = .external, .native_kind = .reference, .idl = "CSSOMString", .name = "CSSOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "animationEventInitDict", .type = .{ .id = "webref/dictionary/AnimationEventInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "AnimationEventInit", .name = "AnimationEventInit", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-animations.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/event/AnimationEvent.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
