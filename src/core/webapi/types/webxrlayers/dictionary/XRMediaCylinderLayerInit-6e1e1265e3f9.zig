// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:219
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRMediaCylinderLayerInit",
    .name = "XRMediaCylinderLayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 219,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "XRMediaLayerInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRMediaCylinderLayerInit/dictionary-member/aspectRatio/9b344ecedcc9bfb948805cfc", .name = "aspectRatio", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"aspectRatio\",\"static\":false,\"special\":[],\"type\":\"float?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 223, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRMediaCylinderLayerInit/dictionary-member/centralAngle/7fca4f4b11bad85a4e85f2a0", .name = "centralAngle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"centralAngle\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0.78539", .source_file = "webxrlayers.idl", .source_line = 222, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRMediaCylinderLayerInit/dictionary-member/radius/0cf7b38bd011cabd7abd56f4", .name = "radius", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"radius\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "2.0", .source_file = "webxrlayers.idl", .source_line = 221, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRMediaCylinderLayerInit/dictionary-member/transform/c19172c802e13f7e410ca3a6", .name = "transform", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 220, .structural_status = .integrated }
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
