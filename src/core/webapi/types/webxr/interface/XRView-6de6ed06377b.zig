// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:132
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRView",
    .name = "XRView",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 132,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRView/attribute/camera/4fd6b89389ef6980a888b883", .name = "camera", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"camera\",\"static\":false,\"special\":[],\"type\":\"XRCamera?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRCamera", .kind = .interface, .native_kind = .reference, .idl = "XRCamera", .name = "XRCamera", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "raw-camera-access.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "XRView/attribute/eye/9c35946bd2bd31b5bd2355a8", .name = "eye", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"eye\",\"static\":false,\"special\":[],\"type\":\"XREye\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XREye", .kind = .enum, .native_kind = .enum, .idl = "XREye", .name = "XREye", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 133, .structural_status = .integrated },
        structural.Member{ .id = "XRView/attribute/index/e19c095f1639521b204fdfe9", .name = "index", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"index\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 134, .structural_status = .integrated },
        structural.Member{ .id = "XRView/attribute/isFirstPersonObserver/d0cfcfb96755e485ff886c0d", .name = "isFirstPersonObserver", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"isFirstPersonObserver\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-ar-module.idl", .source_line = 28, .structural_status = .integrated },
        structural.Member{ .id = "XRView/attribute/projectionMatrix/3e49bb2156e61f6489333d8f", .name = "projectionMatrix", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"projectionMatrix\",\"static\":false,\"special\":[],\"type\":\"Float32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/Float32Array", .kind = .builtin, .native_kind = .reference, .idl = "Float32Array", .name = "Float32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 122, .structural_status = .integrated },
        structural.Member{ .id = "XRView/attribute/recommendedViewportScale/92a36088f8ab61647660c5f6", .name = "recommendedViewportScale", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"recommendedViewportScale\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 135, .structural_status = .integrated },
        structural.Member{ .id = "XRView/attribute/transform/05bf2a5452f392172482af63", .name = "transform", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"transform\",\"static\":false,\"special\":[],\"type\":\"XRRigidTransform\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRRigidTransform", .kind = .interface, .native_kind = .reference, .idl = "XRRigidTransform", .name = "XRRigidTransform", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 123, .structural_status = .integrated },
        structural.Member{ .id = "XRView/operation/requestViewportScale/5b635fba5b9472bcd27e32e7", .name = "requestViewportScale", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestViewportScale\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[{\"type\":\"double?\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{ .{ .name = "scale", .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr.idl", .source_line = 137, .structural_status = .integrated }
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
