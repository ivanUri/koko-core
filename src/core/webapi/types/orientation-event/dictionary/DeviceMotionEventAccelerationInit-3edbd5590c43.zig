// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: orientation-event.idl:61
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DeviceMotionEventAccelerationInit",
    .name = "DeviceMotionEventAccelerationInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "orientation-event.idl",
    .source_line = 61,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DeviceMotionEventAccelerationInit/dictionary-member/x/6d8bdffa0f7d0f471f7e9994", .name = "x", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"x\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "orientation-event.idl", .source_line = 62, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DeviceMotionEventAccelerationInit/dictionary-member/y/8b4210c5a6c0cf57528fe68c", .name = "y", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"y\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "orientation-event.idl", .source_line = 63, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DeviceMotionEventAccelerationInit/dictionary-member/z/4db6da08328ea39c6ba21945", .name = "z", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"z\",\"static\":false,\"special\":[],\"type\":\"double?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "null", .source_file = "orientation-event.idl", .source_line = 64, .structural_status = .integrated }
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
