// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:303
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRVisibilityMaskChangeEventInit",
    .name = "XRVisibilityMaskChangeEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 303,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRVisibilityMaskChangeEventInit/dictionary-member/eye/0d21e37de23f2ea44a477286", .name = "eye", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"eye\",\"static\":false,\"special\":[],\"type\":\"XREye\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/XREye", .kind = .enum, .native_kind = .enum, .idl = "XREye", .name = "XREye", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 305, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRVisibilityMaskChangeEventInit/dictionary-member/index/1e7d96b38445a2353946e5f9", .name = "index", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"index\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 306, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRVisibilityMaskChangeEventInit/dictionary-member/indices/aaf1d23111d571f8571fba03", .name = "indices", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"indices\",\"static\":false,\"special\":[],\"type\":\"Uint32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/Uint32Array", .kind = .builtin, .native_kind = .reference, .idl = "Uint32Array", .name = "Uint32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 308, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRVisibilityMaskChangeEventInit/dictionary-member/session/b2601f431a9cadf2927eb253", .name = "session", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"session\",\"static\":false,\"special\":[],\"type\":\"XRSession\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/XRSession", .kind = .interface, .native_kind = .reference, .idl = "XRSession", .name = "XRSession", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 304, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRVisibilityMaskChangeEventInit/dictionary-member/vertices/4a1253e04bdade78f05c2d0b", .name = "vertices", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"vertices\",\"static\":false,\"special\":[],\"type\":\"Float32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/Float32Array", .kind = .builtin, .native_kind = .reference, .idl = "Float32Array", .name = "Float32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 307, .structural_status = .integrated }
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
