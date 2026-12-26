// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: EXT_texture_mirror_clamp_to_edge.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/EXT_texture_mirror_clamp_to_edge",
    .name = "EXT_texture_mirror_clamp_to_edge",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "EXT_texture_mirror_clamp_to_edge.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "EXT_texture_mirror_clamp_to_edge/constant/MIRROR_CLAMP_TO_EDGE_EXT/5390f3a9a19745c7f80df95e", .name = "MIRROR_CLAMP_TO_EDGE_EXT", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"MIRROR_CLAMP_TO_EDGE_EXT\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "EXT_texture_mirror_clamp_to_edge.idl", .source_line = 8, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
