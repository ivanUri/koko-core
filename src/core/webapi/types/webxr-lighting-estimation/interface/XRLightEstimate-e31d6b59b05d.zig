// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-lighting-estimation.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRLightEstimate",
    .name = "XRLightEstimate",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr-lighting-estimation.idl",
    .source_line = 18,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "XRLightEstimate/attribute/primaryLightDirection/07642c19d8d4f996a121b1b0", .name = "primaryLightDirection", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"primaryLightDirection\",\"static\":false,\"special\":[],\"type\":\"DOMPointReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-lighting-estimation.idl", .source_line = 20, .structural_status = .integrated },
        .{ .id = "XRLightEstimate/attribute/primaryLightIntensity/e0de90ea1e008057fd7100dd", .name = "primaryLightIntensity", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"primaryLightIntensity\",\"static\":false,\"special\":[],\"type\":\"DOMPointReadOnly\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "DOMPointReadOnly", .name = "DOMPointReadOnly", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-lighting-estimation.idl", .source_line = 21, .structural_status = .integrated },
        .{ .id = "XRLightEstimate/attribute/sphericalHarmonicsCoefficients/cdf8d14a9effe5ebb0284d4f", .name = "sphericalHarmonicsCoefficients", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sphericalHarmonicsCoefficients\",\"static\":false,\"special\":[],\"type\":\"Float32Array\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .reference, .idl = "Float32Array", .name = "Float32Array", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr-lighting-estimation.idl", .source_line = 19, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
