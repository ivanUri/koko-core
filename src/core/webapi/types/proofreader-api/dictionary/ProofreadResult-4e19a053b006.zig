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
        structural.Member{ .id = "dictionary/ProofreadResult/dictionary-member/correctedInput/802a71ee30db877d7a7e0669", .name = "correctedInput", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"correctedInput\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 41, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProofreadResult/dictionary-member/corrections/27820f260283ebec389721e6", .name = "corrections", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"corrections\",\"static\":false,\"special\":[],\"type\":\"sequence<ProofreadCorrection>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/dictionary/ProofreadCorrection", .kind = .dictionary, .native_kind = .dictionary, .idl = "ProofreadCorrection", .name = "ProofreadCorrection", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 42, .structural_status = .integrated }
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
