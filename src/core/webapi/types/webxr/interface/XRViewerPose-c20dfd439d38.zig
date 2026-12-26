// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxr.idl:166
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRViewerPose",
    .name = "XRViewerPose",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxr.idl",
    .source_line = 166,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "XRPose",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "XRViewerPose/attribute/views/863ee1f1f6364749124dbbab", .name = "views", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"views\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<XRView>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .kind = .interface, .native_kind = .reference, .idl = "XRView", .name = "XRView", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxr.idl", .source_line = 167, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
