// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:207
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRMediaLayerInit",
    .name = "XRMediaLayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 207,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRMediaLayerInit/dictionary-member/invertStereo/8b2d998a7eba93ad3b7bf04c", .name = "invertStereo", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"invertStereo\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "webxrlayers.idl", .source_line = 210, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRMediaLayerInit/dictionary-member/layout/6c415a0ae3b995d4c6974dcd", .name = "layout", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"layout\",\"static\":false,\"special\":[],\"type\":\"XRLayerLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRLayerLayout", .kind = .enum, .native_kind = .enum, .idl = "XRLayerLayout", .name = "XRLayerLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"mono\"", .source_file = "webxrlayers.idl", .source_line = 209, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRMediaLayerInit/dictionary-member/space/ad4287f7c9629f9faa17bdb6", .name = "space", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"space\",\"static\":false,\"special\":[],\"type\":\"XRSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/XRSpace", .kind = .interface, .native_kind = .reference, .idl = "XRSpace", .name = "XRSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 208, .structural_status = .integrated }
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
