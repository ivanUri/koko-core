// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: orientation-event.idl:21
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DeviceOrientationEventInit",
    .name = "DeviceOrientationEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "orientation-event.idl",
    .source_line = 21,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DeviceOrientationEventInit/dictionary-member/absolute/7f16ad416041a370e31ff9ca", .name = "absolute", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"absolute\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "false", .source_file = "orientation-event.idl", .source_line = 25, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DeviceOrientationEventInit/dictionary-member/alpha/0f5d1af49ef271db40df23a5", .name = "alpha", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"alpha\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "orientation-event.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DeviceOrientationEventInit/dictionary-member/beta/d6946419edb423bc7ede678a", .name = "beta", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"beta\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "orientation-event.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DeviceOrientationEventInit/dictionary-member/gamma/431bd2dfa5ea19c06b5c2c9c", .name = "gamma", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"gamma\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "orientation-event.idl", .source_line = 24, .structural_status = .integrated }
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
