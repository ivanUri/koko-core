// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hit-test.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRTransientInputHitTestOptionsInit",
    .name = "XRTransientInputHitTestOptionsInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr-hit-test.idl",
    .source_line = 18,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRTransientInputHitTestOptionsInit/dictionary-member/entityTypes/0110aba7969dc04006401495", .name = "entityTypes", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"entityTypes\",\"static\":false,\"special\":[],\"type\":\"sequence<XRHitTestTrackableType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/XRHitTestTrackableType", .kind = .enum, .native_kind = .enum, .idl = "XRHitTestTrackableType", .name = "XRHitTestTrackableType", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRTransientInputHitTestOptionsInit/dictionary-member/offsetRay/8c6d9cfc1aec7e10607243dc", .name = "offsetRay", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"offsetRay\",\"static\":false,\"special\":[],\"type\":\"XRRay\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRay", .kind = .interface, .native_kind = .reference, .idl = "XRRay", .name = "XRRay", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRTransientInputHitTestOptionsInit/dictionary-member/profile/955ba97ecb07f4ffa2763d9f", .name = "profile", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"profile\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 19, .structural_status = .integrated }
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
