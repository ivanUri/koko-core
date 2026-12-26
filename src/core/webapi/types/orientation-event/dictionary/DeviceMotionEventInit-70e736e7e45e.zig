// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: orientation-event.idl:73
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/DeviceMotionEventInit",
    .name = "DeviceMotionEventInit",
    .kind = .dictionary,
    .specification = "EVENTS",
    .source_file = "orientation-event.idl",
    .source_line = 73,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/DeviceMotionEventInit/dictionary-member/acceleration/efe95e61a4ba7e55885c05f7", .name = "acceleration", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"acceleration\",\"static\":false,\"special\":[],\"type\":\"DeviceMotionEventAccelerationInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DeviceMotionEventAccelerationInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DeviceMotionEventAccelerationInit", .name = "DeviceMotionEventAccelerationInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 74, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DeviceMotionEventInit/dictionary-member/accelerationIncludingGravity/5c76aab54f4bffe95f8576e3", .name = "accelerationIncludingGravity", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"accelerationIncludingGravity\",\"static\":false,\"special\":[],\"type\":\"DeviceMotionEventAccelerationInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DeviceMotionEventAccelerationInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DeviceMotionEventAccelerationInit", .name = "DeviceMotionEventAccelerationInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 75, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DeviceMotionEventInit/dictionary-member/interval/cb20fa36e061fe18b3eb659d", .name = "interval", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"interval\",\"static\":false,\"special\":[],\"type\":\"double\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "0", .source_file = "orientation-event.idl", .source_line = 77, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/DeviceMotionEventInit/dictionary-member/rotationRate/4b75d124ac57f9412e0884e5", .name = "rotationRate", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"rotationRate\",\"static\":false,\"special\":[],\"type\":\"DeviceMotionEventRotationRateInit\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/dictionary/DeviceMotionEventRotationRateInit", .kind = .dictionary, .native_kind = .dictionary, .idl = "DeviceMotionEventRotationRateInit", .name = "DeviceMotionEventRotationRateInit", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "orientation-event.idl", .source_line = 76, .structural_status = .integrated }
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
