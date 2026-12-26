// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-animations.idl:135
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/Animatable",
    .name = "Animatable",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "web-animations.idl",
    .source_line = 135,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "interface-mixin/Animatable/operation/animate/8f279b39e457ef2394bda2c5", .name = "animate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"animate\",\"static\":false,\"special\":[],\"type\":\"Animation\",\"returnType\":\"Animation\",\"arguments\":[{\"type\":\"object?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"(unrestricted double or KeyframeAnimationOptions)\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/Animation", .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false }, .return_type = .{ .id = "webref/interface/Animation", .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false }, .arguments = &.{ .{ .name = "keyframes", .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "options", .type = .{ .id = "union/8c31cd9190fccffae67b974b", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false }, .{ .id = "webref/dictionary/KeyframeAnimationOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "KeyframeAnimationOptions", .name = "KeyframeAnimationOptions", .nullable = false } } }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-animations.idl", .source_line = 136, .structural_status = .integrated },
        structural.Member{ .id = "interface-mixin/Animatable/operation/getAnimations/bec22e15343f00a3ad8aec20", .name = "getAnimations", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getAnimations\",\"static\":false,\"special\":[],\"type\":\"sequence<Animation>\",\"returnType\":\"sequence<Animation>\",\"arguments\":[{\"type\":\"GetAnimationsOptions\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/Animation", .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false } } }, .return_type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/interface/Animation", .kind = .interface, .native_kind = .reference, .idl = "Animation", .name = "Animation", .nullable = false } } }, .arguments = &.{ .{ .name = "options", .type = .{ .id = "webref/dictionary/GetAnimationsOptions", .kind = .dictionary, .native_kind = .dictionary, .idl = "GetAnimationsOptions", .name = "GetAnimationsOptions", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "web-animations.idl", .source_line = 138, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface_mixin,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
