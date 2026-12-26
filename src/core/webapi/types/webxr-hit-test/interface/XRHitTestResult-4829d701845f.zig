// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hit-test.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRHitTestResult",
    .name = "XRHitTestResult",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-hit-test.idl",
    .source_line = 35,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRHitTestResult/operation/createAnchor/84a13b1fbd2986ec68224fef", .name = "createAnchor", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createAnchor\",\"static\":false,\"special\":[],\"type\":\"Promise<XRAnchor>\",\"returnType\":\"Promise<XRAnchor>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/XRAnchor", .kind = .interface, .native_kind = .reference, .idl = "XRAnchor", .name = "XRAnchor", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/XRAnchor", .kind = .interface, .native_kind = .reference, .idl = "XRAnchor", .name = "XRAnchor", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "anchors.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "XRHitTestResult/operation/getPose/daecc049f39bb9c6eddd344e", .name = "getPose", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getPose\",\"static\":false,\"special\":[],\"type\":\"XRPose?\",\"returnType\":\"XRPose?\",\"arguments\":[{\"type\":\"XRSpace\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/XRPose", .kind = .interface, .native_kind = .reference, .idl = "XRPose", .name = "XRPose", .nullable = true }, .return_type = .{ .id = "webref/interface/XRPose", .kind = .interface, .native_kind = .reference, .idl = "XRPose", .name = "XRPose", .nullable = true }, .arguments = &.{ .{ .name = "baseSpace", .type = .{ .id = "webref/interface/XRSpace", .kind = .interface, .native_kind = .reference, .idl = "XRSpace", .name = "XRSpace", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 36, .structural_status = .integrated }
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
