// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:261
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRInputSourceEventInit",
    .name = "XRInputSourceEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 261,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRInputSourceEventInit/dictionary-member/frame/15ce91a87cb9787215cbcf1b", .name = "frame", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frame\",\"static\":false,\"special\":[],\"type\":\"XRFrame\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/XRFrame", .kind = .interface, .native_kind = .reference, .idl = "XRFrame", .name = "XRFrame", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 262, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRInputSourceEventInit/dictionary-member/inputSource/70b12fae9d31590d8cea73a1", .name = "inputSource", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"inputSource\",\"static\":false,\"special\":[],\"type\":\"XRInputSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/XRInputSource", .kind = .interface, .native_kind = .reference, .idl = "XRInputSource", .name = "XRInputSource", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 263, .structural_status = .integrated }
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
