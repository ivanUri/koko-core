// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: cookiestore.idl:82
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/CookieChangeEventInit",
    .name = "CookieChangeEventInit",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "cookiestore.idl",
    .source_line = 82,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "EventInit",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/CookieChangeEventInit/dictionary-member/changed/1bb0fd355c17b024ca33bfc7", .name = "changed", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"changed\",\"static\":false,\"special\":[],\"type\":\"CookieList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CookieList", .kind = .typedef, .native_kind = .typedef, .idl = "CookieList", .name = "CookieList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cookiestore.idl", .source_line = 83, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/CookieChangeEventInit/dictionary-member/deleted/c45461e8c139a81baaecede7", .name = "deleted", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"deleted\",\"static\":false,\"special\":[],\"type\":\"CookieList\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "webref/typedef/CookieList", .kind = .typedef, .native_kind = .typedef, .idl = "CookieList", .name = "CookieList", .nullable = false, .target = &.{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "cookiestore.idl", .source_line = 84, .structural_status = .integrated }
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
