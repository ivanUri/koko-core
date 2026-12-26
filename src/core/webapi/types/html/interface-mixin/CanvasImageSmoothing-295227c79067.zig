// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:1407
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/CanvasImageSmoothing",
    .name = "CanvasImageSmoothing",
    .kind = .interface_mixin,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 1407,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "interface-mixin/CanvasImageSmoothing/attribute/imageSmoothingEnabled/262de25dd10d4673ac979882", .name = "imageSmoothingEnabled", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"imageSmoothingEnabled\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1409, .structural_status = .integrated }, structural.Member{ .id = "interface-mixin/CanvasImageSmoothing/attribute/imageSmoothingQuality/860ad23e578d28c42145ce1d", .name = "imageSmoothingQuality", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"imageSmoothingQuality\",\"static\":false,\"special\":[],\"type\":\"ImageSmoothingQuality\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ImageSmoothingQuality", .kind = .@"enum", .native_kind = .@"enum", .idl = "ImageSmoothingQuality", .name = "ImageSmoothingQuality", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 1410, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface_mixin,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
