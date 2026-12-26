// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2667
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ImageBitmapOptions",
    .name = "ImageBitmapOptions",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2667,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ImageBitmapOptions/dictionary-member/colorSpaceConversion/fc3097b9ae8405582af16e7a", .name = "colorSpaceConversion", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"colorSpaceConversion\",\"static\":false,\"special\":[],\"type\":\"ColorSpaceConversion\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ColorSpaceConversion", .kind = .enum, .native_kind = .enum, .idl = "ColorSpaceConversion", .name = "ColorSpaceConversion", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"default\"", .source_file = "html.idl", .source_line = 2670, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageBitmapOptions/dictionary-member/imageOrientation/c32558cf2249d61c236df668", .name = "imageOrientation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"imageOrientation\",\"static\":false,\"special\":[],\"type\":\"ImageOrientation\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ImageOrientation", .kind = .enum, .native_kind = .enum, .idl = "ImageOrientation", .name = "ImageOrientation", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"from-image\"", .source_file = "html.idl", .source_line = 2668, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageBitmapOptions/dictionary-member/premultiplyAlpha/b391477ca49c25ba518cc1b4", .name = "premultiplyAlpha", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"premultiplyAlpha\",\"static\":false,\"special\":[],\"type\":\"PremultiplyAlpha\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PremultiplyAlpha", .kind = .enum, .native_kind = .enum, .idl = "PremultiplyAlpha", .name = "PremultiplyAlpha", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"default\"", .source_file = "html.idl", .source_line = 2669, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageBitmapOptions/dictionary-member/resizeHeight/e603c75d4d2073b6826330f8", .name = "resizeHeight", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"resizeHeight\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2672, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageBitmapOptions/dictionary-member/resizeQuality/ec41731a31eadfe76d355d7d", .name = "resizeQuality", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"resizeQuality\",\"static\":false,\"special\":[],\"type\":\"ResizeQuality\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ResizeQuality", .kind = .enum, .native_kind = .enum, .idl = "ResizeQuality", .name = "ResizeQuality", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "\"low\"", .source_file = "html.idl", .source_line = 2673, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ImageBitmapOptions/dictionary-member/resizeWidth/87394afb9161f3720cb9df66", .name = "resizeWidth", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"resizeWidth\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2671, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .dictionary,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
