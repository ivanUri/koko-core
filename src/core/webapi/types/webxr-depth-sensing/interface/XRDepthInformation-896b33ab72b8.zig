// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-depth-sensing.idl:44
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRDepthInformation",
    .name = "XRDepthInformation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-depth-sensing.idl",
    .source_line = 44,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRDepthInformation/attribute/height/68570ad5534baac206553bbb", .name = "height", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "XRDepthInformation/attribute/normDepthBufferFromNormView/0866a4fceaf0c29373313ef3", .name = "normDepthBufferFromNormView", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"normDepthBufferFromNormView\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "XRDepthInformation/attribute/projectionMatrix/3e49bb2156e61f6489333d8f", .name = "projectionMatrix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"projectionMatrix\",\"static\":false,\"special\":[],\"type\":\"Float32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/Float32Array", .kind = .builtin, .native_kind = .reference, .idl = "Float32Array", .name = "Float32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 122, .structural_status = .integrated },
        structural.Member{ .id = "XRDepthInformation/attribute/rawValueToMeters/3a329a9854fc887574585aea", .name = "rawValueToMeters", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rawValueToMeters\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 49, .structural_status = .integrated },
        structural.Member{ .id = "XRDepthInformation/attribute/transform/05bf2a5452f392172482af63", .name = "transform", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 123, .structural_status = .integrated },
        structural.Member{ .id = "XRDepthInformation/attribute/width/983fbe38e91fa21974da60e7", .name = "width", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-depth-sensing.idl", .source_line = 45, .structural_status = .integrated }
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
