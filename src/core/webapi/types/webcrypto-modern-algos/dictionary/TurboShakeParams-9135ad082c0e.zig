// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: webcrypto-modern-algos.idl:83
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/TurboShakeParams",
    .name = "TurboShakeParams",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "webcrypto-modern-algos.idl",
    .source_line = 83,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "Algorithm",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/TurboShakeParams/dictionary-member/domainSeparation/533bc657fa01c7afa32b0989", .name = "domainSeparation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"domainSeparation\",\"static\":false,\"special\":[],\"type\":\"octet\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/octet", .kind = .builtin, .native_kind = .u8, .idl = "octet", .name = "octet", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 85, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/TurboShakeParams/dictionary-member/outputLength/741e2702b99dff9edd9dfbab", .name = "outputLength", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"outputLength\",\"static\":false,\"special\":[],\"type\":\"[EnforceRange]unsigned long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = true, .variadic = false, .type = .{ .id = "external/[EnforceRange]unsigned long", .kind = .external, .native_kind = .reference, .idl = "[EnforceRange]unsigned long", .name = "[EnforceRange]unsigned long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "webcrypto-modern-algos.idl", .source_line = 84, .structural_status = .integrated }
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
