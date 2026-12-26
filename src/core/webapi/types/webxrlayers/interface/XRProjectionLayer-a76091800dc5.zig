// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:34
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRProjectionLayer",
    .name = "XRProjectionLayer",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 34,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "XRCompositionLayer",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRProjectionLayer/attribute/deltaPose/51bc34a0f0f17e96992e8e38", .name = "deltaPose", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"deltaPose\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "XRProjectionLayer/attribute/fixedFoveation/9a3f566231125150dd05c123", .name = "fixedFoveation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fixedFoveation\",\"static\":false,\"special\":[],\"type\":\"float?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 40, .structural_status = .integrated },
        structural.Member{ .id = "XRProjectionLayer/attribute/ignoreDepthValues/c77ba0fe91fab752c80b4131", .name = "ignoreDepthValues", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"ignoreDepthValues\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "XRProjectionLayer/attribute/textureArrayLength/e29524637c49c2b759d5ced7", .name = "textureArrayLength", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"textureArrayLength\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "XRProjectionLayer/attribute/textureHeight/53eeadc48ae9a51b0900bcc4", .name = "textureHeight", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"textureHeight\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "XRProjectionLayer/attribute/textureWidth/194fe0ebbdd04b463794be1b", .name = "textureWidth", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"textureWidth\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 35, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
