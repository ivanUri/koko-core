// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: manifest-incubations.idl:12
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PromptResponseObject",
    .name = "PromptResponseObject",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "manifest-incubations.idl",
    .source_line = 12,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/PromptResponseObject/dictionary-member/userChoice/1af0f087396d51b15262ef1a", .name = "userChoice", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"userChoice\",\"static\":false,\"special\":[],\"type\":\"AppBannerPromptOutcome\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/AppBannerPromptOutcome", .kind = .@"enum", .native_kind = .@"enum", .idl = "AppBannerPromptOutcome", .name = "AppBannerPromptOutcome", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "manifest-incubations.idl", .source_line = 13, .structural_status = .integrated }},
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
