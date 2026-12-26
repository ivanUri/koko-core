// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto-secure-curves.idl:6
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/Ed448Params",
    .name = "Ed448Params",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto-secure-curves.idl",
    .source_line = 6,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "Algorithm",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/Ed448Params/dictionary-member/context/cdb6edc5fd27ad801587d235", .name = "context", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"context\",\"static\":false,\"special\":[],\"type\":\"BufferSource\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .typedef, .native_kind = .typedef, .idl = "BufferSource", .name = "BufferSource", .nullable = false, .target = .{ .kind = .union, .native_kind = .union, .idl = "", .name = "", .nullable = false } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-secure-curves.idl", .source_line = 7, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
