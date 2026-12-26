// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:545
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/HTMLAudioElement",
    .name = "HTMLAudioElement",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 545,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = false,
    .inheritance = "HTMLMediaElement",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "HTMLAudioElement/constructor/constructor/c673147d718f8052da3d52a5", .name = "constructor", .kind = .constructor, .signature = "{\"kind\":\"constructor\",\"name\":\"constructor\",\"static\":false,\"special\":[],\"type\":null,\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .none }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 546, .structural_status = .integrated }},
    .owner = "src/core/webapi/modules/element/html/Audio.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
