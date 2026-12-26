// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-depth-sensing.idl:22
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRDepthStateInit",
    .name = "XRDepthStateInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr-depth-sensing.idl",
    .source_line = 22,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRDepthStateInit/dictionary-member/dataFormatPreference/457f4c85a6533571c15c63a5", .name = "dataFormatPreference", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"dataFormatPreference\",\"static\":false,\"special\":[],\"type\":\"sequence<XRDepthDataFormat>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/XRDepthDataFormat", .kind = .enum, .native_kind = .enum, .idl = "XRDepthDataFormat", .name = "XRDepthDataFormat", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRDepthStateInit/dictionary-member/depthTypeRequest/f9e77f7accf9ff5d01366e55", .name = "depthTypeRequest", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"depthTypeRequest\",\"static\":false,\"special\":[],\"type\":\"sequence<XRDepthType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/XRDepthType", .kind = .enum, .native_kind = .enum, .idl = "XRDepthType", .name = "XRDepthType", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRDepthStateInit/dictionary-member/matchDepthView/11a06964be8773394914ca21", .name = "matchDepthView", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"matchDepthView\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "webxr-depth-sensing.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRDepthStateInit/dictionary-member/usagePreference/7535a3c0105d963996d3f1c7", .name = "usagePreference", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"usagePreference\",\"static\":false,\"special\":[],\"type\":\"sequence<XRDepthUsage>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/XRDepthUsage", .kind = .enum, .native_kind = .enum, .idl = "XRDepthUsage", .name = "XRDepthUsage", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 23, .structural_status = .integrated }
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
