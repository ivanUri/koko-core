// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-animation-worklet.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AnimationWorkletGlobalScope",
    .name = "AnimationWorkletGlobalScope",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-animation-worklet.idl",
    .source_line = 12,
    .partial = false,
    .applicable = false,
    .exposure_contexts = &.{ "AnimationWorklet" },
    .secure_context = false,
    .inheritance = "WorkletGlobalScope",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "AnimationWorkletGlobalScope/operation/registerAnimator/0b58f392765c72881dcc3e32", .name = "registerAnimator", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"registerAnimator\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"AnimatorInstanceConstructor\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "name", .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "animatorCtor", .type = .{ .kind = .callback, .native_kind = .callback, .idl = "AnimatorInstanceConstructor", .name = "AnimatorInstanceConstructor", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-animation-worklet.idl", .source_line = 13, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
