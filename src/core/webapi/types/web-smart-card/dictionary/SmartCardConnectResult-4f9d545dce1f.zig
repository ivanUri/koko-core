// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:84
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SmartCardConnectResult",
    .name = "SmartCardConnectResult",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 84,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "dictionary/SmartCardConnectResult/dictionary-member/activeProtocol/20227e7df3727d56ba787e22", .name = "activeProtocol", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"activeProtocol\",\"static\":false,\"special\":[],\"type\":\"SmartCardProtocol\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SmartCardProtocol", .kind = .@"enum", .native_kind = .@"enum", .idl = "SmartCardProtocol", .name = "SmartCardProtocol", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 86, .structural_status = .integrated }, structural.Member{ .id = "dictionary/SmartCardConnectResult/dictionary-member/connection/afa43fafe97dbbcb0c90ac77", .name = "connection", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"connection\",\"static\":false,\"special\":[],\"type\":\"SmartCardConnection\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/SmartCardConnection", .kind = .interface, .native_kind = .reference, .idl = "SmartCardConnection", .name = "SmartCardConnection", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 85, .structural_status = .integrated } },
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
