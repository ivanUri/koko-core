// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: savedata.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/NetworkInformationSaveData",
    .name = "NetworkInformationSaveData",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "savedata.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/NetworkInformationSaveData/attribute/saveData/9545c219d7d4a83698f227be", .name = "saveData", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"saveData\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "savedata.idl", .source_line = 7, .structural_status = .integrated }},
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface_mixin,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
