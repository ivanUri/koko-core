// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:30
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/SFrameTransformOptions",
    .name = "SFrameTransformOptions",
    .kind = .dictionary,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 30,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/SFrameTransformOptions/dictionary-member/cipherSuite/7dcebf0081709b639795b639", .name = "cipherSuite", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"cipherSuite\",\"static\":false,\"special\":[],\"type\":\"SFrameCipherSuite\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "webref/enum/SFrameCipherSuite", .kind = .@"enum", .native_kind = .@"enum", .idl = "SFrameCipherSuite", .name = "SFrameCipherSuite", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 31, .structural_status = .integrated }},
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
