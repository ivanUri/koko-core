// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webrtc-encoded-transform.idl:46
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface-mixin/SFrameEncryptorManager",
    .name = "SFrameEncryptorManager",
    .kind = .interface_mixin,
    .specification = "WEBRTC",
    .source_file = "webrtc-encoded-transform.idl",
    .source_line = 46,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{},
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{structural.Member{ .id = "interface-mixin/SFrameEncryptorManager/operation/setEncryptionKey/7cd8aa4fba294dcaff7c60b3", .name = "setEncryptionKey", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"setEncryptionKey\",\"static\":false,\"special\":[],\"type\":\"Promise<undefined>\",\"returnType\":\"Promise<undefined>\",\"arguments\":[{\"type\":\"CryptoKey\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]},{\"type\":\"CryptoKeyID\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }} }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{.{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }} }, .arguments = &.{ .{ .name = "key", .type = .{ .id = "webref/interface/CryptoKey", .kind = .interface, .native_kind = .reference, .idl = "CryptoKey", .name = "CryptoKey", .nullable = false }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }, .{ .name = "keyId", .type = .{ .id = "webref/typedef/CryptoKeyID", .kind = .typedef, .native_kind = .typedef, .idl = "CryptoKeyID", .name = "CryptoKeyID", .nullable = false, .target = &.{ .id = "union/e5a7b047392bc11e40359ba9", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" } }, .default_value = "", .source_file = "webrtc-encoded-transform.idl", .source_line = 47, .structural_status = .integrated }},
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
