// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encrypted-media.idl:46
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaKeys",
    .name = "MediaKeys",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "encrypted-media.idl",
    .source_line = 46,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "MediaKeys/operation/createSession/5815527bdbfda4e5a98dfcf9", .name = "createSession", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"createSession\",\"static\":false,\"special\":[],\"type\":\"MediaKeySession\",\"returnType\":\"MediaKeySession\",\"arguments\":[{\"type\":\"MediaKeySessionType\",\"optional\":true,\"variadic\":false,\"default\":\"\\\"temporary\\\"\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/interface/MediaKeySession", .kind = .interface, .native_kind = .reference, .idl = "MediaKeySession", .name = "MediaKeySession", .nullable = false }, .return_type = .{ .id = "webref/interface/MediaKeySession", .kind = .interface, .native_kind = .reference, .idl = "MediaKeySession", .name = "MediaKeySession", .nullable = false }, .arguments = &.{ .{ .name = "sessionType", .type = .{ .id = "webref/enum/MediaKeySessionType", .kind = .enum, .native_kind = .enum, .idl = "MediaKeySessionType", .name = "MediaKeySessionType", .nullable = false }, .optional = true, .variadic = false, .default_value = "\"temporary\"", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "MediaKeys/operation/getStatusForPolicy/d6eddbee3e114f271fb6b885", .name = "getStatusForPolicy", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getStatusForPolicy\",\"static\":false,\"special\":[],\"type\":\"Promise<MediaKeyStatus>\",\"returnType\":\"Promise<MediaKeyStatus>\",\"arguments\":[{\"type\":\"MediaKeysPolicy\",\"optional\":true,\"variadic\":false,\"default\":\"{ }\",\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/MediaKeyStatus", .kind = .enum, .native_kind = .enum, .idl = "MediaKeyStatus", .name = "MediaKeyStatus", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/enum/MediaKeyStatus", .kind = .enum, .native_kind = .enum, .idl = "MediaKeyStatus", .name = "MediaKeyStatus", .nullable = false } } }, .arguments = &.{ .{ .name = "policy", .type = .{ .id = "webref/dictionary/MediaKeysPolicy", .kind = .dictionary, .native_kind = .dictionary, .idl = "MediaKeysPolicy", .name = "MediaKeysPolicy", .nullable = false }, .optional = true, .variadic = false, .default_value = "{ }", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "MediaKeys/operation/setServerCertificate/d95f45c613acaba584d6a8b0", .name = "setServerCertificate", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setServerCertificate\",\"static\":false,\"special\":[],\"type\":\"Promise<boolean>\",\"returnType\":\"Promise<boolean>\",\"arguments\":[{\"type\":\"BufferSource\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false } } }, .arguments = &.{ .{ .name = "serverCertificate", .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 49, .structural_status = .integrated }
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
