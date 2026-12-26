// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: image-capture.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PhotoCapabilities",
    .name = "PhotoCapabilities",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "image-capture.idl",
    .source_line = 18,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/PhotoCapabilities/dictionary-member/fillLightMode/49dc69256cbc185613827e59", .name = "fillLightMode", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"fillLightMode\",\"static\":false,\"special\":[],\"type\":\"sequence<FillLightMode>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/FillLightMode", .kind = .enum, .native_kind = .enum, .idl = "FillLightMode", .name = "FillLightMode", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PhotoCapabilities/dictionary-member/imageHeight/3bb083b093c6f326496b55e6", .name = "imageHeight", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"imageHeight\",\"static\":false,\"special\":[],\"type\":\"MediaSettingsRange\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MediaSettingsRange", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaSettingsRange", .name = "MediaSettingsRange", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PhotoCapabilities/dictionary-member/imageWidth/993944e0e2a1f9d9562387be", .name = "imageWidth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"imageWidth\",\"static\":false,\"special\":[],\"type\":\"MediaSettingsRange\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MediaSettingsRange", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaSettingsRange", .name = "MediaSettingsRange", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/PhotoCapabilities/dictionary-member/redEyeReduction/2377f2ec41c775b5278a227d", .name = "redEyeReduction", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"redEyeReduction\",\"static\":false,\"special\":[],\"type\":\"RedEyeReduction\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/RedEyeReduction", .kind = .enum, .native_kind = .enum, .idl = "RedEyeReduction", .name = "RedEyeReduction", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "image-capture.idl", .source_line = 19, .structural_status = .integrated }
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
