// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs-avc-codec-registration.idl:10
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/AvcEncoderConfig",
    .name = "AvcEncoderConfig",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs-avc-codec-registration.idl",
    .source_line = 10,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/AvcEncoderConfig/dictionary-member/format/4c7ae3049340a929fd38cd01", .name = "format", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"format\",\"static\":false,\"special\":[],\"type\":\"AvcBitstreamFormat\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/AvcBitstreamFormat", .kind = .@"enum", .native_kind = .@"enum", .idl = "AvcBitstreamFormat", .name = "AvcBitstreamFormat", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"avc\"", .source_file = "webcodecs-avc-codec-registration.idl", .source_line = 11, .structural_status = .integrated }},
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
