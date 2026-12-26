// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-webgpu-binding.idl:51
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRGPUEquirectLayerInit",
    .name = "XRGPUEquirectLayerInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr-webgpu-binding.idl",
    .source_line = 51,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "XRGPULayerInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/XRGPUEquirectLayerInit/dictionary-member/centralHorizontalAngle/9d01e470ff548c6018e91bd5", .name = "centralHorizontalAngle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"centralHorizontalAngle\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "6.28318", .source_file = "webxr-webgpu-binding.idl", .source_line = 54, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPUEquirectLayerInit/dictionary-member/lowerVerticalAngle/80331a6b84aedcbddcba1b3c", .name = "lowerVerticalAngle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"lowerVerticalAngle\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "-1.570795", .source_file = "webxr-webgpu-binding.idl", .source_line = 56, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPUEquirectLayerInit/dictionary-member/radius/0cf7b38bd011cabd7abd56f4", .name = "radius", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"radius\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "webxr-webgpu-binding.idl", .source_line = 53, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPUEquirectLayerInit/dictionary-member/transform/c19172c802e13f7e410ca3a6", .name = "transform", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-webgpu-binding.idl", .source_line = 52, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/XRGPUEquirectLayerInit/dictionary-member/upperVerticalAngle/6a05bd65d3d1c3f638ebcb72", .name = "upperVerticalAngle", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"upperVerticalAngle\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "1.570795", .source_file = "webxr-webgpu-binding.idl", .source_line = 55, .structural_status = .integrated }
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
