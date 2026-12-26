// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webxrlayers.idl:122
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRSubImage",
    .name = "XRSubImage",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "webxrlayers.idl",
    .source_line = 122,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "XRSubImage/attribute/viewport/367524bc580bc9d8feeb2402", .name = "viewport", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"viewport\",\"static\":false,\"special\":[],\"type\":\"XRViewport\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .interface, .native_kind = .reference, .idl = "XRViewport", .name = "XRViewport", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webxrlayers.idl", .source_line = 123, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
