// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: shape-detection-api.idl:43
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/BarcodeDetectorOptions",
    .name = "BarcodeDetectorOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "shape-detection-api.idl",
    .source_line = 43,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "dictionary/BarcodeDetectorOptions/dictionary-member/formats/dd943163ccf9e368f09afbaa", .name = "formats", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"formats\",\"static\":false,\"special\":[],\"type\":\"sequence<BarcodeFormat>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{.{ .id = "webref/enum/BarcodeFormat", .kind = .@"enum", .native_kind = .@"enum", .idl = "BarcodeFormat", .name = "BarcodeFormat", .nullable = false }} }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "shape-detection-api.idl", .source_line = 44, .structural_status = .integrated }},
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
