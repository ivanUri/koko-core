// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:20
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRCompositionLayer",
    .name = "XRCompositionLayer",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 20,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "XRLayer",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "XRCompositionLayer/attribute/blendTextureSourceAlpha/fe3476ba43d40373a156b523", .name = "blendTextureSourceAlpha", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"blendTextureSourceAlpha\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "XRCompositionLayer/attribute/forceMonoPresentation/02783f67659ac1cc8bf6d509", .name = "forceMonoPresentation", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"forceMonoPresentation\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 24, .structural_status = .integrated },
        structural.Member{ .id = "XRCompositionLayer/attribute/layout/168868e94c3a5d15f3e7ecdd", .name = "layout", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"layout\",\"static\":false,\"special\":[],\"type\":\"XRLayerLayout\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRLayerLayout", .kind = .enum, .native_kind = .enum, .idl = "XRLayerLayout", .name = "XRLayerLayout", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "XRCompositionLayer/attribute/mipLevels/9e7bf030ef11c45bcdcd4e09", .name = "mipLevels", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"mipLevels\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 26, .structural_status = .integrated },
        structural.Member{ .id = "XRCompositionLayer/attribute/needsRedraw/3c13361231e57465c4bc640d", .name = "needsRedraw", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"needsRedraw\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "XRCompositionLayer/attribute/opacity/c69546957a45a0430b5006de", .name = "opacity", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"opacity\",\"static\":false,\"special\":[],\"type\":\"float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/float", .kind = .builtin, .native_kind = .f32, .idl = "float", .name = "float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "XRCompositionLayer/attribute/quality/03b93944ed57e9fea421b2a5", .name = "quality", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"quality\",\"static\":false,\"special\":[],\"type\":\"XRLayerQuality\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/enum/XRLayerQuality", .kind = .enum, .native_kind = .enum, .idl = "XRLayerQuality", .name = "XRLayerQuality", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 27, .structural_status = .integrated },
        structural.Member{ .id = "XRCompositionLayer/operation/destroy/9c52810f9a18386a3e9cdc51", .name = "destroy", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"destroy\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 31, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
