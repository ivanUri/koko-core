// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations-2.idl:77
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/SequenceEffect",
    .name = "SequenceEffect",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "web-animations-2.idl",
    .source_line = 77,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "GroupEffect",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "SequenceEffect/constructor/constructor/1aa205121d7d9121c0de7a6e", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[{\"type\":\"sequence<AnimationEffect>?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"(unrestricted double or EffectTiming)\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{ .{ .name = "children", .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = true, .children = &.{ .{ .id = "webref/interface/AnimationEffect", .kind = .interface, .native_kind = .reference, .idl = "AnimationEffect", .name = "AnimationEffect", .nullable = false } } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "timing", .type = .{ .id = "union/66c007a91110c00c95c00592", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .{ .id = "webref/dictionary/EffectTiming", .kind = .dictionary, .native_kind = .dictionary, .idl = "EffectTiming", .name = "EffectTiming", .nullable = false } } }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 78, .structural_status = .integrated },
        structural.Member{ .id = "SequenceEffect/operation/clone/a53f02e95554c01caf5f53b6", .name = "clone", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"clone\",\"static\":false,\"special\":[],\"type\":\"SequenceEffect\",\"returnType\":\"SequenceEffect\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/SequenceEffect", .kind = .interface, .native_kind = .reference, .idl = "SequenceEffect", .name = "SequenceEffect", .nullable = false }, .return_type = .{ .id = "webref/interface/SequenceEffect", .kind = .interface, .native_kind = .reference, .idl = "SequenceEffect", .name = "SequenceEffect", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "web-animations-2.idl", .source_line = 81, .structural_status = .integrated }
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
