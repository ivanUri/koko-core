// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: push-api.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/PushManagerAttribute",
    .name = "PushManagerAttribute",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "push-api.idl",
    .source_line = 11,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/PushManagerAttribute/attribute/pushManager/affd30cb077c8e3a77e96a8c", .name = "pushManager", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"pushManager\",\"static\":false,\"special\":[],\"type\":\"PushManager\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/PushManager", .kind = .interface, .native_kind = .reference, .idl = "PushManager", .name = "PushManager", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "push-api.idl", .source_line = 12, .structural_status = .integrated }},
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
