// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: compute-pressure.idl:28
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/PressureRecord",
    .name = "PressureRecord",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "compute-pressure.idl",
    .source_line = 28,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "SharedWorker", "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "PressureRecord/attribute/source/7b0acc7872f99d5c18a4a47b", .name = "source", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"source\",\"static\":false,\"special\":[],\"type\":\"PressureSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PressureSource", .kind = .enum, .native_kind = .enum, .idl = "PressureSource", .name = "PressureSource", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "compute-pressure.idl", .source_line = 29, .structural_status = .integrated },
        structural.Member{ .id = "PressureRecord/attribute/state/374014d2031e0a2d77d22fa1", .name = "state", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"state\",\"static\":false,\"special\":[],\"type\":\"PressureState\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/enum/PressureState", .kind = .enum, .native_kind = .enum, .idl = "PressureState", .name = "PressureState", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "compute-pressure.idl", .source_line = 30, .structural_status = .integrated },
        structural.Member{ .id = "PressureRecord/attribute/time/81b2888428c8d988237a1e26", .name = "time", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"time\",\"static\":false,\"special\":[],\"type\":\"DOMHighResTimeStamp\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/DOMHighResTimeStamp", .kind = .typedef, .native_kind = .typedef, .idl = "DOMHighResTimeStamp", .name = "DOMHighResTimeStamp", .nullable = false, .target = &.{ .id = "builtin/double", .kind = .builtin, .native_kind = .f64, .idl = "double", .name = "double", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "compute-pressure.idl", .source_line = 31, .structural_status = .integrated },
        structural.Member{ .id = "PressureRecord/operation/toJSON/3da79492b921224a8e62b1d1", .name = "toJSON", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"toJSON\",\"static\":false,\"special\":[],\"type\":\"object\",\"returnType\":\"object\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .return_type = .{ .id = "builtin/object", .kind = .builtin, .native_kind = .object, .idl = "object", .name = "object", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "compute-pressure.idl", .source_line = 32, .structural_status = .integrated }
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
