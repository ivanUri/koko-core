// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: permissions.idl:38
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PermissionSetParameters",
    .name = "PermissionSetParameters",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "permissions.idl",
    .source_line = 38,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/PermissionSetParameters/dictionary-member/descriptor/29dd6ef06d78b239fae56ad9", .name = "descriptor", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"descriptor\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions.idl", .source_line = 39, .structural_status = .integrated }, structural.Member{ .id = "dictionary/PermissionSetParameters/dictionary-member/state/595547a2b332b69c3d86264e", .name = "state", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"PermissionState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/PermissionState", .kind = .@"enum", .native_kind = .@"enum", .idl = "PermissionState", .name = "PermissionState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "permissions.idl", .source_line = 40, .structural_status = .integrated } },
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
