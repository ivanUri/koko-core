// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: WEBGL_debug_renderer_info.idl:7
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/WEBGL_debug_renderer_info",
    .name = "WEBGL_debug_renderer_info",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "WEBGL_debug_renderer_info.idl",
    .source_line = 7,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "WEBGL_debug_renderer_info/constant/UNMASKED_RENDERER_WEBGL/516bbdfe4ff74fee611959c0", .name = "UNMASKED_RENDERER_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"UNMASKED_RENDERER_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_debug_renderer_info.idl", .source_line = 10, .structural_status = .integrated },
        structural.Member{ .id = "WEBGL_debug_renderer_info/constant/UNMASKED_VENDOR_WEBGL/4240022f98ce4790501c675e", .name = "UNMASKED_VENDOR_WEBGL", .kind = .constant, .signature = "{\"kind\":\"constant\",\"name\":\"UNMASKED_VENDOR_WEBGL\",\"static\":false,\"special\":[],\"type\":\"GLenum\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/GLenum", .kind = .typedef, .native_kind = .typedef, .idl = "GLenum", .name = "GLenum", .nullable = false, .target = &.{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "WEBGL_debug_renderer_info.idl", .source_line = 9, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/canvas/WebGLRenderingContext.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .implemented,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
