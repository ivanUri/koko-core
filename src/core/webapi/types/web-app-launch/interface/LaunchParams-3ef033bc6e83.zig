// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: web-app-launch.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/LaunchParams",
    .name = "LaunchParams",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "web-app-launch.idl",
    .source_line = 6,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "LaunchParams/attribute/files/6e51c561c16ecab5e46e43a4", .name = "files", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"files\",\"static\":false,\"special\":[],\"type\":\"FrozenArray<FileSystemHandle>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "generic/FrozenArray", .kind = .generic, .native_kind = .sequence, .idl = "FrozenArray", .name = "FrozenArray", .nullable = false, .children = &.{ .{ .id = "webref/interface/FileSystemHandle", .kind = .interface, .native_kind = .reference, .idl = "FileSystemHandle", .name = "FileSystemHandle", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-app-launch.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "LaunchParams/attribute/targetURL/5fc831e790b510010021e92c", .name = "targetURL", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"targetURL\",\"static\":false,\"special\":[],\"type\":\"DOMString?\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = true }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "web-app-launch.idl", .source_line = 7, .structural_status = .integrated }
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
