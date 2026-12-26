// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-automation.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MockCapturePromptResultConfiguration",
    .name = "MockCapturePromptResultConfiguration",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "mediacapture-automation.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/MockCapturePromptResultConfiguration/dictionary-member/getDisplayMedia/bc791e520a823d39c5464fd0", .name = "getDisplayMedia", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"getDisplayMedia\",\"static\":false,\"special\":[],\"type\":\"MockCapturePromptResult\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MockCapturePromptResult", .kind = .@"enum", .native_kind = .@"enum", .idl = "MockCapturePromptResult", .name = "MockCapturePromptResult", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-automation.idl", .source_line = 13, .structural_status = .integrated }, structural.Member{ .id = "dictionary/MockCapturePromptResultConfiguration/dictionary-member/getUserMedia/71d44e51fde4e281c9bf700c", .name = "getUserMedia", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"getUserMedia\",\"static\":false,\"special\":[],\"type\":\"MockCapturePromptResult\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MockCapturePromptResult", .kind = .@"enum", .native_kind = .@"enum", .idl = "MockCapturePromptResult", .name = "MockCapturePromptResult", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-automation.idl", .source_line = 12, .structural_status = .integrated } },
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
