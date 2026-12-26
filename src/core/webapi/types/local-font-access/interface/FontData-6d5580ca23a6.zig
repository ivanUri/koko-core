// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: local-font-access.idl:16
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/FontData",
    .name = "FontData",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "local-font-access.idl",
    .source_line = 16,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "FontData/attribute/family/d45521bb42c3219681d49231", .name = "family", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"family\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "local-font-access.idl", .source_line = 22, .structural_status = .integrated },
        structural.Member{ .id = "FontData/attribute/fullName/2e94fab01430d6e8feaa5619", .name = "fullName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"fullName\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "local-font-access.idl", .source_line = 21, .structural_status = .integrated },
        structural.Member{ .id = "FontData/attribute/postscriptName/f56a66deb16bce3fff10d18f", .name = "postscriptName", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"postscriptName\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "local-font-access.idl", .source_line = 20, .structural_status = .integrated },
        structural.Member{ .id = "FontData/attribute/style/609e76a8f73d53de4f472fe1", .name = "style", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"style\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "local-font-access.idl", .source_line = 23, .structural_status = .integrated },
        structural.Member{ .id = "FontData/operation/blob/ac6bf7b13a3eab6f3a13759b", .name = "blob", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"blob\",\"static\":false,\"special\":[],\"type\":\"Promise<Blob>\",\"returnType\":\"Promise<Blob>\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Blob", .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false } } }, .return_type = .{ .id = "generic/Promise", .kind = .generic, .native_kind = .promise, .idl = "Promise", .name = "Promise", .nullable = false, .children = &.{ .{ .id = "webref/interface/Blob", .kind = .interface, .native_kind = .reference, .idl = "Blob", .name = "Blob", .nullable = false } } }, .arguments = &.{}, .default_value = "", .source_file = "local-font-access.idl", .source_line = 17, .structural_status = .integrated }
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
