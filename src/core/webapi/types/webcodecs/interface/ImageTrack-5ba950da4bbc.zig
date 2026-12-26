// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcodecs.idl:533
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/ImageTrack",
    .name = "ImageTrack",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webcodecs.idl",
    .source_line = 533,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "DedicatedWorker", "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "ImageTrack/attribute/animated/85bf11ee6951295be100520b", .name = "animated", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"animated\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 534, .structural_status = .integrated },
        structural.Member{ .id = "ImageTrack/attribute/frameCount/0b0b7eddbfd6d161cf3d6b4b", .name = "frameCount", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"frameCount\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long", .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 535, .structural_status = .integrated },
        structural.Member{ .id = "ImageTrack/attribute/repetitionCount/a696c3d2f2fd4be999409d0a", .name = "repetitionCount", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"repetitionCount\",\"static\":false,\"special\":[],\"type\":\"unrestricted float\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/unrestricted float", .kind = .builtin, .native_kind = .f32, .idl = "unrestricted float", .name = "unrestricted float", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 536, .structural_status = .integrated },
        structural.Member{ .id = "ImageTrack/attribute/selected/03d507705ad5d1cc3ffe6222", .name = "selected", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"selected\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcodecs.idl", .source_line = 537, .structural_status = .integrated }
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
