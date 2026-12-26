// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// This declaration is a typed WebIDL structural contract, not a global runtime registration.
// Source: proofreader-api.idl:45
const structural = @import("../../Structural.zig");

pub const definition = structural.Definition{
    .id = "webref/dictionary/ProofreadCorrection",
    .name = "ProofreadCorrection",
    .kind = .dictionary,
    .specification = "OTHER",
    .source_file = "proofreader-api.idl",
    .source_line = 45,
    .partial = false,
    .applicable = null,
    .exposure_contexts = &.{  },
    .secure_context = false,
    .inheritance = "",
    .type = .{ .kind = .none },
    .values = &.{  },
    .members = &.{
        structural.Member{ .id = "dictionary/ProofreadCorrection/dictionary-member/correction/5713f38a63f7a7a2fba63b81", .name = "correction", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"correction\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 48, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProofreadCorrection/dictionary-member/endIndex/889ed26407800c1c004bfd28", .name = "endIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"endIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 47, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProofreadCorrection/dictionary-member/explanation/1642c91b95d3dc80e1a85807", .name = "explanation", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"explanation\",\"static\":false,\"special\":[],\"type\":\"DOMString\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/DOMString", .kind = .builtin, .native_kind = .string, .idl = "DOMString", .name = "DOMString", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 50, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProofreadCorrection/dictionary-member/startIndex/d76a3c4edd24eaa4c3c9c1f8", .name = "startIndex", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"startIndex\",\"static\":false,\"special\":[],\"type\":\"unsigned long long\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "builtin/unsigned long long", .kind = .builtin, .native_kind = .u64, .idl = "unsigned long long", .name = "unsigned long long", .nullable = false }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 46, .structural_status = .integrated },
        structural.Member{ .id = "dictionary/ProofreadCorrection/dictionary-member/types/1ae2cfc714ca0f7302e6f845", .name = "types", .kind = .dictionary_member, .signature = "{\"kind\":\"dictionary-member\",\"name\":\"types\",\"static\":false,\"special\":[],\"type\":\"sequence<CorrectionType>\",\"returnType\":null,\"arguments\":[]}", .static = false, .readonly = false, .required = false, .variadic = false, .type = .{ .id = "generic/sequence", .kind = .generic, .native_kind = .sequence, .idl = "sequence", .name = "sequence", .nullable = false, .children = &.{ .{ .id = "webref/enum/CorrectionType", .kind = .enum, .native_kind = .enum, .idl = "CorrectionType", .name = "CorrectionType", .nullable = false } } }, .return_type = .{ .kind = .none }, .arguments = &.{}, .default_value = "", .source_file = "proofreader-api.idl", .source_line = 49, .structural_status = .integrated }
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
