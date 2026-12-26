// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: netinfo.idl:33
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NetworkInformation",
    .name = "NetworkInformation",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "netinfo.idl",
    .source_line = 33,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window", "Worker" },
    .secure_context = false,
    .inheritance = "EventTarget",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NetworkInformation/attribute/downlink/a6057018da327a67d82c25f5", .name = "downlink", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"downlink\",\"static\":false,\"special\":[],\"type\":\"Megabit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Megabit", .kind = .typedef, .native_kind = .typedef, .idl = "Megabit", .name = "Megabit", .nullable = false, .target = &.{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "netinfo.idl", .source_line = 37, .structural_status = .integrated },
        structural.Member{ .id = "NetworkInformation/attribute/downlinkMax/3736938d173d8e143b7e2dc4", .name = "downlinkMax", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"downlinkMax\",\"static\":false,\"special\":[],\"type\":\"Megabit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Megabit", .kind = .typedef, .native_kind = .typedef, .idl = "Megabit", .name = "Megabit", .nullable = false, .target = &.{ .id = "builtin/unrestricted double", .kind = .builtin, .native_kind = .f64, .idl = "unrestricted double", .name = "unrestricted double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "netinfo.idl", .source_line = 36, .structural_status = .integrated },
        structural.Member{ .id = "NetworkInformation/attribute/effectiveType/d47b7316c208f2e474abcfb1", .name = "effectiveType", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"effectiveType\",\"static\":false,\"special\":[],\"type\":\"EffectiveConnectionType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/EffectiveConnectionType", .kind = .enum, .native_kind = .enum, .idl = "EffectiveConnectionType", .name = "EffectiveConnectionType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "netinfo.idl", .source_line = 35, .structural_status = .integrated },
        structural.Member{ .id = "NetworkInformation/attribute/onchange/6691fb272de23bff31c272f5", .name = "onchange", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"onchange\",\"static\":false,\"special\":[],\"type\":\"EventHandler\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/EventHandler", .kind = .typedef, .native_kind = .typedef, .idl = "EventHandler", .name = "EventHandler", .nullable = false, .target = &.{ .id = "webref/callback/EventHandlerNonNull", .kind = .callback, .native_kind = .callback, .idl = "EventHandlerNonNull", .name = "EventHandlerNonNull", .nullable = true } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "netinfo.idl", .source_line = 39, .structural_status = .integrated },
        structural.Member{ .id = "NetworkInformation/attribute/rtt/5636eddfa8e3f97ac5ba5700", .name = "rtt", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"rtt\",\"static\":false,\"special\":[],\"type\":\"Millisecond\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/Millisecond", .kind = .typedef, .native_kind = .typedef, .idl = "Millisecond", .name = "Millisecond", .nullable = false, .target = &.{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "netinfo.idl", .source_line = 38, .structural_status = .integrated },
        structural.Member{ .id = "NetworkInformation/attribute/saveData/9545c219d7d4a83698f227be", .name = "saveData", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"saveData\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "savedata.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "NetworkInformation/attribute/type/e3146ce1d1423077bafdcd7b", .name = "type", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"type\",\"static\":false,\"special\":[],\"type\":\"ConnectionType\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/ConnectionType", .kind = .enum, .native_kind = .enum, .idl = "ConnectionType", .name = "ConnectionType", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "netinfo.idl", .source_line = 34, .structural_status = .integrated }
    },
    .owner = "src/core/webapi/modules/netinfo/NetworkInformation.zig",
    .owner_kind = .handwritten,
    .structural_status = .integrated,
    .implementation_status = .partial,
};

pub const native = structural.NativeSkeleton{
    .id = definition.id, .name = definition.name, .kind = .interface,
    .definition = &definition, .members = definition.members, .values = definition.values, .type = definition.type,
};
