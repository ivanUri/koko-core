// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: presentation-api.idl:46
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/PresentationConnectionAvailableEventInit",
    .name = "PresentationConnectionAvailableEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "presentation-api.idl",
    .source_line = 46,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/PresentationConnectionAvailableEventInit/dictionary-member/connection/afa43fafe97dbbcb0c90ac77", .name = "connection", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"connection\",\"static\":false,\"special\":[],\"type\":\"PresentationConnection\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/interface/PresentationConnection", .kind = .interface, .native_kind = .reference, .idl = "PresentationConnection", .name = "PresentationConnection", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "presentation-api.idl", .source_line = 47, .structural_status = .integrated }},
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
