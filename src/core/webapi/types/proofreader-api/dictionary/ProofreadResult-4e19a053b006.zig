// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: proofreader-api.idl:40
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ProofreadResult",
    .name = "ProofreadResult",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "proofreader-api.idl",
    .source_line = 40,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        .{ .id = "dictionary/ProofreadResult/dictionary-member/correctedInput/802a71ee30db877d7a7e0669", .name = "correctedInput", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"correctedInput\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 41, .structural_status = .integrated },
        .{ .id = "dictionary/ProofreadResult/dictionary-member/corrections/27820f260283ebec389721e6", .name = "corrections", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"corrections\",\"static\":false,\"special\":[],\"type\":\"sequence<ProofreadCorrection>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .kind = .dictionary, .native_kind = .dictionary, .idl = "ProofreadCorrection", .name = "ProofreadCorrection", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 42, .structural_status = .integrated }
    },
    .owner = "",
    .owner_kind = .generated,
    .structural_status = .integrated,
    .implementation_status = .out_of_scope,
};
