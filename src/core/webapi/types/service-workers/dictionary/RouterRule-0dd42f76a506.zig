// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: service-workers.idl:174
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RouterRule",
    .name = "RouterRule",
    .kind = .dictionary,
    .specification = "WORKERS",
    .source_file = "service-workers.idl",
    .source_line = 174,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/RouterRule/dictionary-member/condition/bd38743ff212d7999b9a737c", .name = "condition", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"condition\",\"static\":false,\"special\":[],\"type\":\"RouterCondition\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/dictionary/RouterCondition", .kind = .dictionary, .native_kind = .dictionary, .idl = "RouterCondition", .name = "RouterCondition", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 175, .structural_status = .integrated }, structural.Member{ .id = "dictionary/RouterRule/dictionary-member/source/67583448df47d2224cd0a48c", .name = "source", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"RouterSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/typedef/RouterSource", .kind = .typedef, .native_kind = .typedef, .idl = "RouterSource", .name = "RouterSource", .nullable = false, .target = &.{ .id = "union/8a9fa5212110df15afd43bac", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "service-workers.idl", .source_line = 176, .structural_status = .integrated } },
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
