// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-streams.idl:172
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaDeviceInfo",
    .name = "MediaDeviceInfo",
    .kind = .interface,
    .specification = "STREAMS",
    .source_file = "mediacapture-streams.idl",
    .source_line = 172,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaDeviceInfo/attribute/deviceId/27a1f934615bd00a313e30ca", .name = "deviceId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"deviceId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 173, .structural_status = .integrated },
        structural.Member{ .id = "MediaDeviceInfo/attribute/groupId/ec5e321b8b9f0b8617d13434", .name = "groupId", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"groupId\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 176, .structural_status = .integrated },
        structural.Member{ .id = "MediaDeviceInfo/attribute/kind/4c3c12b67519c07c1b71c77e", .name = "kind", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"kind\",\"static\":false,\"special\":[],\"type\":\"MediaDeviceKind\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/MediaDeviceKind", .kind = .enum, .native_kind = .enum, .idl = "MediaDeviceKind", .name = "MediaDeviceKind", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 174, .structural_status = .integrated },
        structural.Member{ .id = "MediaDeviceInfo/attribute/label/62b25ff41e7d5e22befa3923", .name = "label", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"label\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 175, .structural_status = .integrated },
        structural.Member{ .id = "MediaDeviceInfo/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-streams.idl", .source_line = 177, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/html/navigator_extras.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
