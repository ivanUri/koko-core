// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hit-test.idl:40
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRTransientInputHitTestResult",
    .name = "XRTransientInputHitTestResult",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-hit-test.idl",
    .source_line = 40,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "XRTransientInputHitTestResult/attribute/inputSource/5bb530291d7b5f9ad890a086", .name = "inputSource", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"inputSource\",\"static\":false,\"special\":[],\"type\":\"XRInputSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "XRInputSource", .name = "XRInputSource", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 41, .structural_status = .integrated },
        .{ .id = "XRTransientInputHitTestResult/attribute/results/cefbc19d4d5c97567cf75a69", .name = "results", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"results\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<XRHitTestResult>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "XRHitTestResult", .name = "XRHitTestResult", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-hit-test.idl", .source_line = 42, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
