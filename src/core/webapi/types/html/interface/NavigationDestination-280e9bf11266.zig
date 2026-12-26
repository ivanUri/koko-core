// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: html.idl:2099
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/interface/NavigationDestination",
    .name = "NavigationDestination",
    .kind = .interface,
    .specification = "OTHER",
    .source_file = "html.idl",
    .source_line = 2099,
    .partial = false,
    .applicable = true,
    .exposure_contexts = &.{ "Window" },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "NavigationDestination/attribute/id/5e373901d658b7b57bee071e", .name = "id", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2102, .structural_status = .integrated },
        structural.Member{ .id = "NavigationDestination/attribute/index/e19c095f1639521b204fdfe9", .name = "index", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"index\",\"static\":false,\"special\":[],\"type\":\"long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/long long", .kind = .builtin, .native_kind = .i64, .idl = "long long", .name = "long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2103, .structural_status = .integrated },
        structural.Member{ .id = "NavigationDestination/attribute/key/2befcf60cf61da810f6e28dd", .name = "key", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"key\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2101, .structural_status = .integrated },
        structural.Member{ .id = "NavigationDestination/attribute/sameDocument/daa5fd4cc27f610bff45f19c", .name = "sameDocument", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"sameDocument\",\"static\":false,\"special\":[],\"type\":\"boolean\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/boolean", .kind = .builtin, .native_kind = .boolean, .idl = "boolean", .name = "boolean", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2104, .structural_status = .integrated },
        structural.Member{ .id = "NavigationDestination/attribute/url/069e7d79c88ceee88df76015", .name = "url", .kind = .attribute, .signature = "{\"kind\":\"attribute\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = true, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2100, .structural_status = .integrated },
        structural.Member{ .id = "NavigationDestination/operation/getState/715dc465c37b4876b71dd802", .name = "getState", .kind = .operation, .signature = "{\"kind\":\"operation\",\"name\":\"getState\",\"static\":false,\"special\":[],\"type\":\"any\",\"returnType\":\"any\",\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .return_type = .{ .id = "builtin/any", .kind = .builtin, .native_kind = .any, .idl = "any", .name = "any", .nullable = false }, .arguments = &.{}, .default_value = "", .source_file = "html.idl", .source_line = 2106, .structural_status = .integrated }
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
