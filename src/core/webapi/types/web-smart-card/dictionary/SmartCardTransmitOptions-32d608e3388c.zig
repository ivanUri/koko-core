// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-smart-card.idl:127
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SmartCardTransmitOptions",
    .name = "SmartCardTransmitOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "web-smart-card.idl",
    .source_line = 127,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/SmartCardTransmitOptions/dictionary-member/protocol/f59dd2ac1f9f67504167a7d3", .name = "protocol", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"protocol\",\"static\":false,\"special\":[],\"type\":\"SmartCardProtocol\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/SmartCardProtocol", .kind = .@"enum", .native_kind = .@"enum", .idl = "SmartCardProtocol", .name = "SmartCardProtocol", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-smart-card.idl", .source_line = 128, .structural_status = .integrated }},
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
