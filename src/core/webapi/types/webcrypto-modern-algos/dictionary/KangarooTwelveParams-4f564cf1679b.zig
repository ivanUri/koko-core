// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto-modern-algos.idl:88
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/KangarooTwelveParams",
    .name = "KangarooTwelveParams",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto-modern-algos.idl",
    .source_line = 88,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "Algorithm",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/KangarooTwelveParams/dictionary-member/customization/653e4d01a40936c5c2de2957", .name = "customization", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"customization\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 90, .structural_status = .integrated },
        .{ .id = "dictionary/KangarooTwelveParams/dictionary-member/outputLength/741e2702b99dff9edd9dfbab", .name = "outputLength", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputLength\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 89, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
