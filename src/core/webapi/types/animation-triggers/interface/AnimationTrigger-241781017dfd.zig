// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: animation-triggers.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/AnimationTrigger",
    .name = "AnimationTrigger",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "animation-triggers.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "AnimationTrigger/attribute/activationRangeEnd/d4500640c17178c6de4440c0", .name = "activationRangeEnd", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"activationRangeEnd\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 12, .structural_status = .integrated },
        structural.Member{ .id = "AnimationTrigger/attribute/activationRangeStart/643eb7d337189eb558690918", .name = "activationRangeStart", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"activationRangeStart\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 11, .structural_status = .integrated },
        structural.Member{ .id = "AnimationTrigger/attribute/activeRangeEnd/d38e7d916cff977c8926e436", .name = "activeRangeEnd", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"activeRangeEnd\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 14, .structural_status = .integrated },
        structural.Member{ .id = "AnimationTrigger/attribute/activeRangeStart/aa466d6a355ae630960f39bf", .name = "activeRangeStart", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"activeRangeStart\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 13, .structural_status = .integrated },
        structural.Member{ .id = "AnimationTrigger/attribute/behavior/5aa6bd7850c023061dc4afd9", .name = "behavior", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"behavior\",\"static\":false,\"special\":[],\"type\":\"AnimationTriggerBehavior\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/AnimationTriggerBehavior", .kind = .external, .native_kind = .reference, .idl = "AnimationTriggerBehavior", .name = "AnimationTriggerBehavior", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "AnimationTrigger/attribute/timeline/14684664265ec858d5fb1196", .name = "timeline", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"timeline\",\"static\":false,\"special\":[],\"type\":\"AnimationTimeline\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/AnimationTimeline", .kind = .interface, .native_kind = .reference, .idl = "AnimationTimeline", .name = "AnimationTimeline", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "AnimationTrigger/constructor/constructor/327092e531ca92feb2f178e5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"AnimationTriggerOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/AnimationTriggerOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "AnimationTriggerOptions", .name = "AnimationTriggerOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "animation-triggers.idl", .source_line = 8, .structural_status = .integrated }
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
