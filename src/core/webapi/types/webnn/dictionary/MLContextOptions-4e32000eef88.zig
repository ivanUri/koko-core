// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webnn.idl:18
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/MLContextOptions",
    .name = "MLContextOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webnn.idl",
    .source_line = 18,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/MLContextOptions/dictionary-member/accelerated/df6deae6b353737dab571fee", .name = "accelerated", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"accelerated\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "true", .source_file = "webnn.idl", .source_line = 20, .structural_status = .integrated }, structural.Member{ .id = "dictionary/MLContextOptions/dictionary-member/powerPreference/d3f52b37eb59c20924e0ca3e", .name = "powerPreference", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"powerPreference\",\"static\":false,\"special\":[],\"type\":\"MLPowerPreference\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MLPowerPreference", .kind = .@"enum", .native_kind = .@"enum", .idl = "MLPowerPreference", .name = "MLPowerPreference", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"default\"", .source_file = "webnn.idl", .source_line = 19, .structural_status = .integrated } },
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
