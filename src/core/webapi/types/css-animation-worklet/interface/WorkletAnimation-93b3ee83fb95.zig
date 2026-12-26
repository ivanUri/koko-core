// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: css-animation-worklet.idl:26
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WorkletAnimation",
    .name = "WorkletAnimation",
    .kind = .interface,
    .specification = "CSSOM",
    .source_file = "css-animation-worklet.idl",
    .source_line = 26,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "Animation",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "WorkletAnimation/attribute/animatorName/94534c79ec2d4f01d92e2a4f", .name = "animatorName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animatorName\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "css-animation-worklet.idl", .source_line = 31, .structural_status = .integrated }, structural.Member{ .id = "WorkletAnimation/constructor/constructor/a2f36497322490dbdd570b9e", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"DOMString\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"(AnimationEffect or sequence<AnimationEffect>)?\",\"optional\":true,\"variadic\":false,\"default\":\"null\",\"extendedAttributes\":[]},{\"type\":\"AnimationTimeline?\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"any\",\"optional\":true,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "animatorName", .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "effects", .type = .{ .id = "union/a6d4c039bbfd80398ef8a90e", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = true, .children = &.{ .{ .id = "webref/interface/AnimationEffect", .kind = .interface, .native_kind = .reference, .idl = "AnimationEffect", .name = "AnimationEffect", .nullable = false }, .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } } }, .optional = true, .variadic = false, .default_value = "null", .extended_attributes_json = "[]" }, .{ .name = "timeline", .type = .{ .id = "webref/interface/AnimationTimeline", .kind = .interface, .native_kind = .reference, .idl = "AnimationTimeline", .name = "AnimationTimeline", .nullable = true }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .optional = true, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "css-animation-worklet.idl", .source_line = 27, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
