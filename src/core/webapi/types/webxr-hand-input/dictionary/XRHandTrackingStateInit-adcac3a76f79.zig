// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr-hand-input.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/XRHandTrackingStateInit",
    .name = "XRHandTrackingStateInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webxr-hand-input.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/XRHandTrackingStateInit/dictionary-member/frequencyHint/25bdb80153703919f5eb532e", .name = "frequencyHint", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"frequencyHint\",\"static\":false,\"special\":[],\"type\":\"XRHandTrackingFrequencyHint\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRHandTrackingFrequencyHint", .kind = .@"enum", .native_kind = .@"enum", .idl = "XRHandTrackingFrequencyHint", .name = "XRHandTrackingFrequencyHint", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"default\"", .source_file = "webxr-hand-input.idl", .source_line = 12, .structural_status = .integrated }},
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
