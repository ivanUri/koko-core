// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:234
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRMediaFisheyeLayerInit",
    .name = "XRMediaFisheyeLayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 234,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "XRMediaLayerInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRMediaFisheyeLayerInit/dictionary-member/lens/16d1d8470da2852706f81eb4", .name = "lens", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lens\",\"static\":false,\"special\":[],\"type\":\"XRFisheyeLens\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/XRFisheyeLens", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRFisheyeLens", .name = "XRFisheyeLens", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 236, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRMediaFisheyeLayerInit/dictionary-member/rightLens/05d8fb0d2e5792fdee66e83e", .name = "rightLens", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rightLens\",\"static\":false,\"special\":[],\"type\":\"XRFisheyeLens\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/XRFisheyeLens", .kind = .dictionary, .native_kind = .dictionary, .idl = "XRFisheyeLens", .name = "XRFisheyeLens", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 237, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRMediaFisheyeLayerInit/dictionary-member/transform/c19172c802e13f7e410ca3a6", .name = "transform", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 235, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRMediaFisheyeLayerInit/dictionary-member/visibleFieldOfView/1d97b410380ed60a6a1a060d", .name = "visibleFieldOfView", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"visibleFieldOfView\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 238, .structural_status = .integrated }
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
