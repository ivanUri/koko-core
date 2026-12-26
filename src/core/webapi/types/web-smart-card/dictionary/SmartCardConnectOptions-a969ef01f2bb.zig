// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:95
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SmartCardConnectOptions",
    .name = "SmartCardConnectOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 95,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/SmartCardConnectOptions/dictionary-member/preferredProtocols/3663a859a728b5cfd955c5a2", .name = "preferredProtocols", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"preferredProtocols\",\"static\":false,\"special\":[],\"type\":\"sequence<SmartCardProtocol>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{.{ .id = "webref/enum/SmartCardProtocol", .kind = .@"enum", .native_kind = .@"enum", .idl = "SmartCardProtocol", .name = "SmartCardProtocol", .nullable = false }} }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 96, .structural_status = .integrated }},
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
