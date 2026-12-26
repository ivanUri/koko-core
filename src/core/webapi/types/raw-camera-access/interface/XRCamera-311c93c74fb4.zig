// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: raw-camera-access.idl:11
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/XRCamera",
    .name = "XRCamera",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "raw-camera-access.idl",
    .source_line = 11,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = true,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "XRCamera/attribute/height/68570ad5534baac206553bbb", .name = "height", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"height\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "raw-camera-access.idl", .source_line = 13, .structural_status = .integrated },
        .{ .id = "XRCamera/attribute/width/983fbe38e91fa21974da60e7", .name = "width", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"width\",\"static\":false,\"special\":[],\"type\":\"unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .u32, .idl = "unsigned long", .name = "unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "raw-camera-access.idl", .source_line = 12, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .stub,
};
