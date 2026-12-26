// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-lighting-estimation.idl:24
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRLightProbeInit",
    .name = "XRLightProbeInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr-lighting-estimation.idl",
    .source_line = 24,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/XRLightProbeInit/dictionary-member/reflectionFormat/228f1a4cf66219dcfda86cbf", .name = "reflectionFormat", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"reflectionFormat\",\"static\":false,\"special\":[],\"type\":\"XRReflectionFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRReflectionFormat", .kind = .@"enum", .native_kind = .@"enum", .idl = "XRReflectionFormat", .name = "XRReflectionFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"srgba8\"", .source_file = "webxr-lighting-estimation.idl", .source_line = 25, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .dictionary,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
