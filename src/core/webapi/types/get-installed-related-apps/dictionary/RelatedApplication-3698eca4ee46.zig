// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: get-installed-related-apps.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/RelatedApplication",
    .name = "RelatedApplication",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "get-installed-related-apps.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/RelatedApplication/dictionary-member/id/ea5f400ac4b65e2542b71ef6", .name = "id", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"id\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "get-installed-related-apps.idl", .source_line = 9, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RelatedApplication/dictionary-member/platform/e2ec2993315bf789acd5a43a", .name = "platform", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"platform\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "get-installed-related-apps.idl", .source_line = 7, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RelatedApplication/dictionary-member/url/4b35051d7e6fe4ac07777372", .name = "url", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"url\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "get-installed-related-apps.idl", .source_line = 8, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/RelatedApplication/dictionary-member/version/920d6ceb543da5dbfd7ebda5", .name = "version", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"version\",\"static\":false,\"special\":[],\"type\":\"USVString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/USVString", .kind = .builtin, .native_kind = .string, .idl = "USVString", .name = "USVString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "get-installed-related-apps.idl", .source_line = 10, .structural_status = .integrated }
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
