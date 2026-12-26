// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encrypted-media.idl:35
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaKeySystemAccess",
    .name = "MediaKeySystemAccess",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "encrypted-media.idl",
    .source_line = 35,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaKeySystemAccess/attribute/keySystem/f81cfcb6f27b538271b73dd7", .name = "keySystem", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"keySystem\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "MediaKeySystemAccess/operation/createMediaKeys/b2cb2bfddbb279580710d67e", .name = "createMediaKeys", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createMediaKeys\",\"static\":false,\"special\":[],\"type\":\"Promise<MediaKeys>\",\"returnType\":\"Promise<MediaKeys>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaKeys", .kind = .interface, .native_kind = .reference, .idl = "MediaKeys", .name = "MediaKeys", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/MediaKeys", .kind = .interface, .native_kind = .reference, .idl = "MediaKeys", .name = "MediaKeys", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "MediaKeySystemAccess/operation/getConfiguration/955ea41ecd21793021a4bbb3", .name = "getConfiguration", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getConfiguration\",\"static\":false,\"special\":[],\"type\":\"MediaKeySystemConfiguration\",\"returnType\":\"MediaKeySystemConfiguration\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/MediaKeySystemConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaKeySystemConfiguration", .name = "MediaKeySystemConfiguration", .nullable = false }, .return_type = .{ .id = "webref/dictionary/MediaKeySystemConfiguration", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaKeySystemConfiguration", .name = "MediaKeySystemConfiguration", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 37, .structural_status = .integrated }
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
