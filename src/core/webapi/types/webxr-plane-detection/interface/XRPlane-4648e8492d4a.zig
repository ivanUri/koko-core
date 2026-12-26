// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-plane-detection.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRPlane",
    .name = "XRPlane",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-plane-detection.idl",
    .source_line = 12,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "XRPlane/attribute/lastChangedTime/9c76559a60f9236515cd21fc", .name = "lastChangedTime", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"lastChangedTime\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-plane-detection.idl", .source_line = 17, .structural_status = .integrated },
        .{ .id = "XRPlane/attribute/orientation/fbfe586987edffb89e7ba803", .name = "orientation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"orientation\",\"static\":false,\"special\":[],\"type\":\"XRPlaneOrientation?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .enum, .native_kind = .enum, .idl = "XRPlaneOrientation", .name = "XRPlaneOrientation", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-plane-detection.idl", .source_line = 16, .structural_status = .integrated },
        .{ .id = "XRPlane/attribute/planeSpace/fc168fb8dfdaa148b394b228", .name = "planeSpace", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"planeSpace\",\"static\":false,\"special\":[],\"type\":\"XRSpace\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "XRSpace", .name = "XRSpace", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-plane-detection.idl", .source_line = 13, .structural_status = .integrated },
        .{ .id = "XRPlane/attribute/polygon/6695fc507bc351bcad0561f1", .name = "polygon", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"polygon\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<DOMPointReadOnly>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-plane-detection.idl", .source_line = 15, .structural_status = .integrated },
        .{ .id = "XRPlane/attribute/semanticLabel/8b0881152960b4d2b67dccae", .name = "semanticLabel", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"semanticLabel\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-plane-detection.idl", .source_line = 18, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
