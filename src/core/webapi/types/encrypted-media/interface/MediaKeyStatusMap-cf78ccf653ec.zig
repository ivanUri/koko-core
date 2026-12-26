// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: encrypted-media.idl:78
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/MediaKeyStatusMap",
    .name = "MediaKeyStatusMap",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "encrypted-media.idl",
    .source_line = 78,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{"Window"},
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{},
    .members = &.{ structural.Member{ .id = "MediaKeyStatusMap/attribute/size/54b5406c4027ceb7c1acdec8", .name = "size", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"size\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 80, .structural_status = .integrated }, structural.Member{ .id = "MediaKeyStatusMap/iterable/anonymous/6ec87e18cdf70949d18b7f22", .name = "iterable", .kind = .iterable, .signature = "{\"kind\":\"iterable\",\"name\":null,\"static\":false,\"special\":[],\"type\":\"BufferSource,MediaKeyStatus\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "external/BufferSource,MediaKeyStatus", .kind = .external, .native_kind = .reference, .idl = "BufferSource,MediaKeyStatus", .name = "BufferSource,MediaKeyStatus", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 79, .structural_status = .integrated }, structural.Member{ .id = "MediaKeyStatusMap/operation/get/ceca66ade28d602b978dd07d", .name = "get", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"get\",\"static\":false,\"special\":[],\"type\":\"(MediaKeyStatus or undefined)\",\"returnType\":\"(MediaKeyStatus or undefined)\",\"arguments\":[{\"type\":\"BufferSource\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "union/8f02ffa2fba7265ae190d077", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/enum/MediaKeyStatus", .kind = .@"enum", .native_kind = .@"enum", .idl = "MediaKeyStatus", .name = "MediaKeyStatus", .nullable = false }, .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .return_type = .{ .id = "union/141a3f6934ba829011a72cee", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false, .children = &.{ .{ .id = "webref/enum/MediaKeyStatus", .kind = .@"enum", .native_kind = .@"enum", .idl = "MediaKeyStatus", .name = "MediaKeyStatus", .nullable = false }, .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false } } }, .arguments = &.{.{ .name = "keyId", .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 82, .structural_status = .integrated }, structural.Member{ .id = "MediaKeyStatusMap/operation/has/9e9515bbe14d55c4c08e65ac", .name = "has", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"has\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":\"boolean\",\"arguments\":[{\"type\":\"BufferSource\",\"optional\":false,\"variadic\":false,\"default\":null,\"extendedAttributes\":[]}]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .arguments = &.{.{ .name = "keyId", .type = .{ .id = "webref/typedef/BufferSource", .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = &.{ .id = "union/2fe6f6658704a537ea27557c", .kind = .@"union", .native_kind = .@"union", .idl = "", .name = "", .nullable = false } }, .optional = false, .variadic = false, .default_value = "", .extended_attributes_json = "[]" }}, .default_value = "", .source_file = "encrypted-media.idl", .source_line = 81, .structural_status = .integrated } },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id,
    .name = definition.name,
    .kind = .interface,
    .definition = &definition,
    .members = definition.members,
    .values = definition.values,
    .type = definition.type,
};
