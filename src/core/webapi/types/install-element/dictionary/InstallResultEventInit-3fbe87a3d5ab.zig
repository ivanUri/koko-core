// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: install-element.idl:47
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/InstallResultEventInit",
    .name = "InstallResultEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "install-element.idl",
    .source_line = 47,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/InstallResultEventInit/dictionary-member/result/474d910b8ab251238c50b429", .name = "result", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"result\",\"static\":false,\"special\":[],\"type\":\"InstallResult\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/InstallResult", .kind = .@"enum", .native_kind = .@"enum", .idl = "InstallResult", .name = "InstallResult", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"aborted\"", .source_file = "install-element.idl", .source_line = 48, .structural_status = .integrated }},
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
