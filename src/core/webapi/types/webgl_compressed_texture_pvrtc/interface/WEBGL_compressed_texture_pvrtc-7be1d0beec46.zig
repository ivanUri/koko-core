// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: WEBGL_compressed_texture_pvrtc.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WEBGL_compressed_texture_pvrtc",
    .name = "WEBGL_compressed_texture_pvrtc",
    .kind = .interface,
    .specification = "WEBRTC",
    .source_file = "WEBGL_compressed_texture_pvrtc.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "WEBGL_compressed_texture_pvrtc/constant/COMPRESSED_RGB_PVRTC_2BPPV1_IMG/7cfc2f75322a538dc8be07f8", .name = "COMPRESSED_RGB_PVRTC_2BPPV1_IMG", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGB_PVRTC_2BPPV1_IMG\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_pvrtc.idl", .source_line = 10, .structural_status = .integrated },
        .{ .id = "WEBGL_compressed_texture_pvrtc/constant/COMPRESSED_RGB_PVRTC_4BPPV1_IMG/dc0c9b20a365305e2b3b9a01", .name = "COMPRESSED_RGB_PVRTC_4BPPV1_IMG", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGB_PVRTC_4BPPV1_IMG\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_pvrtc.idl", .source_line = 9, .structural_status = .integrated },
        .{ .id = "WEBGL_compressed_texture_pvrtc/constant/COMPRESSED_RGBA_PVRTC_2BPPV1_IMG/f6289bf2f197a09ca86638e5", .name = "COMPRESSED_RGBA_PVRTC_2BPPV1_IMG", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGBA_PVRTC_2BPPV1_IMG\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_pvrtc.idl", .source_line = 12, .structural_status = .integrated },
        .{ .id = "WEBGL_compressed_texture_pvrtc/constant/COMPRESSED_RGBA_PVRTC_4BPPV1_IMG/122040d605e2a6d24931a9cc", .name = "COMPRESSED_RGBA_PVRTC_4BPPV1_IMG", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"COMPRESSED_RGBA_PVRTC_4BPPV1_IMG\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_compressed_texture_pvrtc.idl", .source_line = 11, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
