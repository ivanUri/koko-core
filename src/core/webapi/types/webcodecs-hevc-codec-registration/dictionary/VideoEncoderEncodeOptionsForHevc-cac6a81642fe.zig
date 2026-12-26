// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs-hevc-codec-registration.idl:23
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/VideoEncoderEncodeOptionsForHevc",
    .name = "VideoEncoderEncodeOptionsForHevc",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcodecs-hevc-codec-registration.idl",
    .source_line = 23,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/VideoEncoderEncodeOptionsForHevc/dictionary-member/quantizer/6c6df585b09adecc7b0992f3", .name = "quantizer", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"quantizer\",\"static\":false,\"special\":[],\"type\":\"unsigned short?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned short", .kind = .builtin, .native_kind = .u16, .idl = "unsigned short", .name = "unsigned short", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs-hevc-codec-registration.idl", .source_line = 24, .structural_status = .integrated }},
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
