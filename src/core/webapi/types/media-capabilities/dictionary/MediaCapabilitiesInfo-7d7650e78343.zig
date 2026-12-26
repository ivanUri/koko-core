// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: media-capabilities.idl:86
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MediaCapabilitiesInfo",
    .name = "MediaCapabilitiesInfo",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "media-capabilities.idl",
    .source_line = 86,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/MediaCapabilitiesInfo/dictionary-member/powerEfficient/79d66e02a75c7e056e7786f8", .name = "powerEfficient", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"powerEfficient\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 89, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesInfo/dictionary-member/smooth/fab49f07f9dcab04e1f3ef27", .name = "smooth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"smooth\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 88, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/MediaCapabilitiesInfo/dictionary-member/supported/5bf90e231bc2b91f69144100", .name = "supported", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"supported\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "media-capabilities.idl", .source_line = 87, .structural_status = .integrated }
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
