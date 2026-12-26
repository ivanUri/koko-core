// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: mediacapture-fromelement.idl:14
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/CanvasCaptureMediaStreamTrack",
    .name = "CanvasCaptureMediaStreamTrack",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "mediacapture-fromelement.idl",
    .source_line = 14,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "MediaStreamTrack",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "CanvasCaptureMediaStreamTrack/attribute/canvas/79b330a2ad21da8ced290f28", .name = "canvas", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"canvas\",\"static\":false,\"special\":[],\"type\":\"HTMLCanvasElement\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "webref/interface/HTMLCanvasElement", .kind = .interface, .native_kind = .reference, .idl = "HTMLCanvasElement", .name = "HTMLCanvasElement", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-fromelement.idl", .source_line = 15, .structural_status = .integrated },
        structural.Member{ .id = "CanvasCaptureMediaStreamTrack/operation/requestFrame/a6cceac8ddf5f0b19522cad5", .name = "requestFrame", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"requestFrame\",\"static\":false,\"special\":[],\"type\":\"undefined\",\"returnType\":\"undefined\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .return_type = .{ .id = "builtin/undefined", .kind = .builtin, .native_kind = .void, .idl = "undefined", .name = "undefined", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "mediacapture-fromelement.idl", .source_line = 16, .structural_status = .integrated }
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
